package com.digitalamin.app

import android.content.Intent
import android.net.Uri
import android.os.Build
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

/**
 * Receives a backup file opened with "Open with Digital Amin" or "Share" and hands its text
 * to Flutter over the `digital_amin/incoming_file` channel.
 */
class MainActivity : FlutterActivity() {
    private var channel: MethodChannel? = null
    private var pendingText: String? = null
    private var pickChannel: PickFileChannel? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        val methodChannel =
            MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
        methodChannel.setMethodCallHandler { call, result ->
            if (call.method == "takeInitial") {
                result.success(pendingText)
                pendingText = null
            } else {
                result.notImplemented()
            }
        }
        channel = methodChannel
        pickChannel = PickFileChannel(this, flutterEngine.dartExecutor.binaryMessenger)
        pendingText = readText(intent)
    }

    @Suppress("DEPRECATION")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        val handled = pickChannel?.onActivityResult(requestCode, resultCode, data) == true
        if (!handled) super.onActivityResult(requestCode, resultCode, data)
    }

    @Suppress("DEPRECATION")
    override fun onRequestPermissionsResult(
        requestCode: Int,
        permissions: Array<out String>,
        grantResults: IntArray,
    ) {
        val granted = grantResults.isNotEmpty() &&
                grantResults[0] == android.content.pm.PackageManager.PERMISSION_GRANTED
        val handled = pickChannel?.onPermissionResult(requestCode, granted) == true
        if (!handled) super.onRequestPermissionsResult(requestCode, permissions, grantResults)
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        val text = readText(intent) ?: return
        channel?.invokeMethod("incomingFile", text)
    }

    private fun readText(intent: Intent?): String? {
        val uri = fileUri(intent) ?: return null
        return try {
            contentResolver.openInputStream(uri)?.use { stream ->
                val bytes = stream.readBytes()
                if (bytes.size > MAX_BYTES) null else bytes.toString(Charsets.UTF_8)
            }
        } catch (error: Exception) {
            null
        }
    }

    /** The file of "Open with" (VIEW) or of "Share" (SEND), if any. */
    @Suppress("DEPRECATION")
    private fun fileUri(intent: Intent?): Uri? {
        return when (intent?.action) {
            Intent.ACTION_VIEW -> intent.data
            Intent.ACTION_SEND ->
                if (Build.VERSION.SDK_INT >= 33) {
                    intent.getParcelableExtra(Intent.EXTRA_STREAM, Uri::class.java)
                } else {
                    intent.getParcelableExtra(Intent.EXTRA_STREAM) as? Uri
                }
            else -> null
        }
    }

    private companion object {
        const val CHANNEL = "digital_amin/incoming_file"
        const val MAX_BYTES = 5 * 1024 * 1024
    }
}
