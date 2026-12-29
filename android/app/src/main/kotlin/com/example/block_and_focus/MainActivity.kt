package com.example.block_and_focus

import android.content.ActivityNotFoundException
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.os.PowerManager
import android.provider.Settings
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

/**
 * Opens system settings pages for reminders. Every page falls back to the
 * app's own system settings page, which exists on every phone. Never asks
 * for REQUEST_IGNORE_BATTERY_OPTIMIZATIONS (Play policy): it only shows
 * the lists where the user can change it.
 */
class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "manufacturer" -> result.success(Build.MANUFACTURER ?: "")
                    "appLabel" -> result.success(
                        applicationInfo.loadLabel(packageManager).toString(),
                    )
                    "isIgnoringBatteryOptimizations" -> {
                        val power = getSystemService(Context.POWER_SERVICE) as PowerManager
                        result.success(power.isIgnoringBatteryOptimizations(packageName))
                    }
                    "openAppSettings" -> result.success(openAppSettings())
                    "openNotificationSettings" -> result.success(
                        open(
                            Intent(Settings.ACTION_APP_NOTIFICATION_SETTINGS)
                                .putExtra(Settings.EXTRA_APP_PACKAGE, packageName),
                        ) || openAppSettings(),
                    )
                    "openBatteryOptimizationSettings" -> result.success(
                        open(Intent(Settings.ACTION_IGNORE_BATTERY_OPTIMIZATION_SETTINGS)) ||
                            openAppSettings(),
                    )
                    // True when a vendor page opened, false after falling back.
                    "openVendorBackgroundSettings" -> {
                        val opened = vendorIntents().any { open(it) }
                        if (!opened) openAppSettings()
                        result.success(opened)
                    }
                    else -> result.notImplemented()
                }
            }
    }

    private fun openAppSettings(): Boolean = open(
        Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS)
            .setData(Uri.fromParts("package", packageName, null)),
    )

    private fun open(intent: Intent): Boolean = try {
        startActivity(intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK))
        true
    } catch (e: ActivityNotFoundException) {
        false
    } catch (e: SecurityException) {
        false
    }

    /** Known vendor pages, most specific first. They move between OS versions. */
    private fun vendorIntents(): List<Intent> {
        fun component(pkg: String, cls: String) =
            Intent().setComponent(ComponentName(pkg, cls))
        return when (Build.MANUFACTURER.lowercase()) {
            "samsung" -> listOf(
                component("com.samsung.android.lool", "com.samsung.android.sm.battery.ui.BatteryActivity"),
                component("com.samsung.android.lool", "com.samsung.android.sm.ui.battery.BatteryActivity"),
            )
            "xiaomi", "redmi", "poco" -> listOf(
                component("com.miui.securitycenter", "com.miui.permcenter.autostart.AutoStartManagementActivity"),
                component("com.miui.powerkeeper", "com.miui.powerkeeper.ui.HiddenAppsConfigActivity")
                    .putExtra("package_name", packageName)
                    .putExtra("package_label", applicationInfo.loadLabel(packageManager)),
            )
            "oppo", "realme", "oneplus" -> listOf(
                component("com.coloros.safecenter", "com.coloros.safecenter.permission.startup.StartupAppListActivity"),
                component("com.coloros.safecenter", "com.coloros.safecenter.startupapp.StartupAppListActivity"),
                component("com.oppo.safe", "com.oppo.safe.permission.startup.StartupAppListActivity"),
            )
            "vivo", "iqoo" -> listOf(
                component("com.vivo.permissionmanager", "com.vivo.permissionmanager.activity.BgStartUpManagerActivity"),
                component("com.iqoo.secure", "com.iqoo.secure.ui.phoneoptimize.BgStartUpManager"),
            )
            else -> emptyList()
        }
    }

    private companion object {
        const val CHANNEL = "goal_app/system_settings"
    }
}
