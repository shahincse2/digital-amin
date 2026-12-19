package com.digitalamin.app

import android.app.Activity
import android.content.Intent
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel

/**
 * Lets the user pick any file with Android's own "Choose a file" list
 * (ACTION_GET_CONTENT inside a chooser). Apps that offer files, such as
 * Samsung My Files, show up in it, so the user can browse all storage.
 * No permission is needed. The file's text is sent back to Flutter.
 */
class PickFileChannel(
    private val activity: Activity,
    messenger: BinaryMessenger,
) : MethodChannel.MethodCallHandler {

    private var pending: MethodChannel.Result? = null

    init {
        MethodChannel(messenger, CHANNEL).setMethodCallHandler(this)
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        if (call.method != "pickText") {
            result.notImplemented()
            return
        }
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
        const val MAX_BYTES = 5 * 1024 * 1024
    }
}
