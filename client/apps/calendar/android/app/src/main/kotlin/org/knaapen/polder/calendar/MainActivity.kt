package org.knaapen.polder.calendar

import io.flutter.embedding.android.FlutterActivity

class MainActivity : FlutterActivity() {
    override fun onResume() {
        super.onResume()
        DailyLauncherIcon.update(this)
    }
}
