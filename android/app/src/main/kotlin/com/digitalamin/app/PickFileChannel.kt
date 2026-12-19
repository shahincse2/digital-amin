package com.digitalamin.app

import android.app.Activity
import android.content.ContentValues
import android.Manifest
import android.content.Intent
import android.content.pm.PackageManager
import android.media.MediaScannerConnection
import android.os.Build
import android.os.Environment
import android.provider.MediaStore
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.io.File

/**
 * File helpers for the backup feature.
 *
 * - `pickText`: Android's own "Choose a file" list (ACTION_GET_CONTENT inside a
 *   chooser). Apps such as Samsung My Files show up in it. No permission needed.
 * - `saveText`: saves a file straight into Download/Digital Amin through MediaStore.
 *   No page is opened. Android 10+ needs no permission; Android 9 and older asks for the
 *   storage permission once and writes into the Download folder directly.
 */
class PickFileChannel(
    private val activity: Activity,
    messenger: BinaryMessenger,
) : MethodChannel.MethodCallHandler {

    private var pending: MethodChannel.Result? = null
    private var pendingSave: Triple<String, ByteArray, MethodChannel.Result>? = null

    init {
        MethodChannel(messenger, CHANNEL).setMethodCallHandler(this)
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "pickText" -> pickText(call, result)
            "saveText" -> saveText(call, result)
            else -> result.notImplemented()
        }
    }

    private fun pickText(call: MethodCall, result: MethodChannel.Result) {
        if (pending != null) {
            result.error("busy", "A file is already being picked", null)
            return
        }
        pending = result
        val getContent = Intent(Intent.ACTION_GET_CONTENT).apply {
            type = "*/*"
            addCategory(Intent.CATEGORY_OPENABLE)
        }
        @Suppress("DEPRECATION")
        activity.startActivityForResult(
            Intent.createChooser(getContent, call.argument<String>("title") ?: "Choose a file"),
            REQUEST_CODE,
        )
    }

    private fun saveText(call: MethodCall, result: MethodChannel.Result) {
        val fileName = call.argument<String>("fileName")
        val text = call.argument<String>("text")
        if (fileName == null || text == null) {
            result.error("bad_args", "fileName and text are required", null)
            return
        }
        val bytes = text.toByteArray(Charsets.UTF_8)
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.Q) {
            // Android 9 and older: needs the storage permission, asked once.
            if (activity.checkSelfPermission(Manifest.permission.WRITE_EXTERNAL_STORAGE) !=
                PackageManager.PERMISSION_GRANTED
            ) {
                if (pendingSave != null) {
                    result.error("busy", "A file is already being saved", null)
                    return
                }
                pendingSave = Triple(fileName, bytes, result)
                activity.requestPermissions(
                    arrayOf(Manifest.permission.WRITE_EXTERNAL_STORAGE),
                    PERMISSION_CODE,
                )
                return
            }
        }
        finishSave(fileName, bytes, result)
    }

    private fun finishSave(fileName: String, bytes: ByteArray, result: MethodChannel.Result) {
        try {
            result.success(
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
                    saveToDownloads(fileName, bytes)
                } else {
                    saveLegacy(fileName, bytes)
                },
            )
        } catch (e: Exception) {
            result.error("save_failed", e.message, null)
        }
    }

    /** Returns where the file ended up, for example `Download/Digital Amin/x.json`. */
    private fun saveToDownloads(fileName: String, bytes: ByteArray): String {
        val folder = "${Environment.DIRECTORY_DOWNLOADS}/Digital Amin"
        val values = ContentValues().apply {
            put(MediaStore.Downloads.DISPLAY_NAME, fileName)
            // "application/octet-stream" keeps the name exactly as given.
            put(MediaStore.Downloads.MIME_TYPE, "application/octet-stream")
            put(MediaStore.Downloads.RELATIVE_PATH, folder)
            put(MediaStore.Downloads.IS_PENDING, 1)
        }
        val resolver = activity.contentResolver
        val uri = resolver.insert(MediaStore.Downloads.EXTERNAL_CONTENT_URI, values)
            ?: throw IllegalStateException("Could not create the file")
        try {
            val stream = resolver.openOutputStream(uri)
                ?: throw IllegalStateException("Could not open the file")
            stream.use { it.write(bytes) }
            values.clear()
            values.put(MediaStore.Downloads.IS_PENDING, 0)
            resolver.update(uri, values, null, null)
        } catch (e: Exception) {
            resolver.delete(uri, null, null)
            throw e
        }
        // MediaStore adds " (1)" when the name is taken: report the real name.
        val finalName = resolver
            .query(uri, arrayOf(MediaStore.MediaColumns.DISPLAY_NAME), null, null, null)
            ?.use { if (it.moveToFirst()) it.getString(0) else null }
            ?: fileName
        return "$folder/$finalName"
    }

    /** Android 9 and older: writes the file into the public Download folder directly. */
    @Suppress("DEPRECATION")
    private fun saveLegacy(fileName: String, bytes: ByteArray): String {
        val downloads =
            Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS)
        val folder = File(downloads, "Digital Amin")
        if (!folder.exists() && !folder.mkdirs()) {
            throw IllegalStateException("Could not create the folder")
        }
        val dot = fileName.lastIndexOf('.')
        val base = if (dot > 0) fileName.substring(0, dot) else fileName
        val extension = if (dot > 0) fileName.substring(dot) else ""
        var file = File(folder, fileName)
        var count = 1
        while (file.exists()) {
            file = File(folder, "$base ($count)$extension")
            count++
        }
        file.writeBytes(bytes)
        MediaScannerConnection.scanFile(activity, arrayOf(file.absolutePath), null, null)
        return "${Environment.DIRECTORY_DOWNLOADS}/Digital Amin/${file.name}"
    }

    /** Called by MainActivity after the permission question. */
    fun onPermissionResult(requestCode: Int, granted: Boolean): Boolean {
        if (requestCode != PERMISSION_CODE) return false
        val (fileName, bytes, result) = pendingSave ?: return true
        pendingSave = null
        if (!granted) {
            result.error("permission_denied", "Storage permission was denied", null)
            return true
        }
        finishSave(fileName, bytes, result)
        return true
    }

    /** Called by MainActivity. Returns true when the result was for this channel. */
    fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?): Boolean {
        if (requestCode != REQUEST_CODE) return false
        val result = pending ?: return true
        pending = null

        val uri = data?.data
        if (resultCode != Activity.RESULT_OK || uri == null) {
            result.success(null) // cancelled
            return true
        }
        try {
            val bytes = activity.contentResolver.openInputStream(uri)?.use { it.readBytes() }
                ?: throw IllegalStateException("Could not open the file")
            if (bytes.size > MAX_BYTES) throw IllegalStateException("File is too big")
            result.success(bytes.toString(Charsets.UTF_8))
        } catch (e: Exception) {
            result.error("read_failed", e.message, null)
        }
        return true
    }

    private companion object {
        const val CHANNEL = "digital_amin/pick_file"
        const val REQUEST_CODE = 7421
        const val PERMISSION_CODE = 7423
        const val MAX_BYTES = 5 * 1024 * 1024
    }
}
