package org.knaapen.polder.calendar

import android.app.AlarmManager
import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.os.Build
import java.time.LocalDate
import java.time.ZoneId

// Launchers only draw a live date for their own calendar app, so we swap to the alias whose icon shows today.
object DailyLauncherIcon {
    private const val DAYS_IN_MONTH = 31
    private const val STATIC_ALIAS = "Launcher"
    private const val DAY_ALIAS_PREFIX = "LauncherDay"

    fun update(context: Context) {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return
        val today = LocalDate.now().dayOfMonth
        val packageManager = context.packageManager
        val wanted = alias(context, "$DAY_ALIAS_PREFIX$today")
        setEnabled(packageManager, wanted, true)
        val others = listOf(alias(context, STATIC_ALIAS)) +
            (1..DAYS_IN_MONTH).filter { it != today }.map { alias(context, "$DAY_ALIAS_PREFIX$it") }
        others.forEach { setEnabled(packageManager, it, false) }
        scheduleNextMidnight(context)
    }

    private fun alias(context: Context, name: String) =
        ComponentName(context, "${MainActivity::class.java.name.substringBeforeLast('.')}.$name")

    private fun setEnabled(packageManager: PackageManager, component: ComponentName, enabled: Boolean) {
        val state = if (enabled) {
            PackageManager.COMPONENT_ENABLED_STATE_ENABLED
        } else {
            PackageManager.COMPONENT_ENABLED_STATE_DISABLED
        }
        if (packageManager.getComponentEnabledSetting(component) == state) return
        packageManager.setComponentEnabledSetting(component, state, PackageManager.DONT_KILL_APP)
    }

    private fun scheduleNextMidnight(context: Context) {
        val alarmManager = context.getSystemService(AlarmManager::class.java) ?: return
        val nextMidnight = LocalDate.now().plusDays(1).atStartOfDay(ZoneId.systemDefault()).toInstant().toEpochMilli()
        val intent = PendingIntent.getBroadcast(
            context,
            0,
            Intent(context, DailyLauncherIconReceiver::class.java),
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )
        alarmManager.set(AlarmManager.RTC, nextMidnight, intent)
    }
}

class DailyLauncherIconReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) = DailyLauncherIcon.update(context)
}
