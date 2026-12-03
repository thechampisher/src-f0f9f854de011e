package org.mozilla.gecko;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.Build;
import android.os.SystemClock;
import android.util.Log;
import com.google.firebase.analytics.FirebaseAnalytics;
import org.mozilla.gecko.annotation.WrapForJNI;

/* JADX INFO: loaded from: classes6.dex */
public class GeckoBatteryManager extends BroadcastReceiver {
    private static final String LOGTAG = "GeckoBatteryManager";
    private static final boolean kDefaultCharging = true;
    private static final double kDefaultLevel = 1.0d;
    private static final double kDefaultRemainingTime = 0.0d;
    private static final double kUnknownRemainingTime = -1.0d;
    private static boolean sCharging = true;
    private static final GeckoBatteryManager sInstance = new GeckoBatteryManager();
    private static long sLastLevelChange = 0;
    private static double sLevel = 1.0d;
    private static boolean sNotificationsEnabled;
    private static double sRemainingTime;
    private Context mApplicationContext;
    private final IntentFilter mFilter;
    private boolean mIsEnabled;

    @WrapForJNI(calledFrom = "ui", dispatchTo = "gecko")
    private static native void onBatteryChange(double d, boolean z, double d2);

    public static GeckoBatteryManager getInstance() {
        return sInstance;
    }

    private GeckoBatteryManager() {
        IntentFilter intentFilter = new IntentFilter();
        this.mFilter = intentFilter;
        intentFilter.addAction("android.intent.action.BATTERY_CHANGED");
    }

    public synchronized void start(Context context) {
        if (this.mIsEnabled) {
            Log.w(LOGTAG, "Already started!");
            return;
        }
        Context applicationContext = context.getApplicationContext();
        this.mApplicationContext = applicationContext;
        Intent intentRegisterReceiver = applicationContext.registerReceiver(this, this.mFilter);
        if (intentRegisterReceiver == null) {
            Log.e(LOGTAG, "Registering receiver failed");
            return;
        }
        this.mIsEnabled = true;
        double intExtra = intentRegisterReceiver.getIntExtra(FirebaseAnalytics.Param.LEVEL, -1);
        double intExtra2 = intentRegisterReceiver.getIntExtra("scale", -1);
        if (intExtra == kUnknownRemainingTime || intExtra2 == kUnknownRemainingTime) {
            Log.e(LOGTAG, "Failed to get battery level!");
            sLevel = 1.0d;
        } else {
            sLevel = intExtra / intExtra2;
        }
    }

    public synchronized void stop() {
        if (!this.mIsEnabled) {
            Log.w(LOGTAG, "Already stopped!");
            return;
        }
        this.mApplicationContext.unregisterReceiver(this);
        this.mApplicationContext = null;
        this.mIsEnabled = false;
    }

    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        if (!intent.getAction().equals("android.intent.action.BATTERY_CHANGED")) {
            Log.e(LOGTAG, "Got an unexpected intent!");
            return;
        }
        boolean zIsCharging = isCharging();
        double level = getLevel();
        if (intent.getBooleanExtra("present", false) || Build.MODEL.equals("Galaxy Nexus")) {
            int intExtra = intent.getIntExtra("plugged", -1);
            if (intExtra == -1) {
                sCharging = true;
                Log.e(LOGTAG, "Failed to get the plugged status!");
            } else {
                sCharging = intExtra != 0;
            }
            if (sCharging != zIsCharging) {
                sRemainingTime = kUnknownRemainingTime;
                sLastLevelChange = 0L;
            }
            double intExtra2 = intent.getIntExtra(FirebaseAnalytics.Param.LEVEL, -1);
            double intExtra3 = intent.getIntExtra("scale", -1);
            if (intExtra2 == kUnknownRemainingTime || intExtra3 == kUnknownRemainingTime) {
                Log.e(LOGTAG, "Failed to get battery level!");
                sLevel = 1.0d;
            } else {
                sLevel = intExtra2 / intExtra3;
            }
            double d = sLevel;
            if (d == 1.0d && sCharging) {
                sRemainingTime = 0.0d;
            } else if (d != level) {
                if (sLastLevelChange != 0) {
                    long jElapsedRealtime = SystemClock.elapsedRealtime();
                    long j = (jElapsedRealtime - sLastLevelChange) / 1000;
                    double d2 = sLevel;
                    double d3 = d2 - level;
                    if (sCharging) {
                        if (d3 < 0.0d) {
                            sRemainingTime = kUnknownRemainingTime;
                        } else {
                            sRemainingTime = Math.round((j / d3) * (1.0d - d2));
                        }
                    } else if (d3 > 0.0d) {
                        Log.w(LOGTAG, "When discharging, level should decrease!");
                        sRemainingTime = kUnknownRemainingTime;
                    } else {
                        sRemainingTime = Math.round((j / (-d3)) * d2);
                    }
                    sLastLevelChange = jElapsedRealtime;
                } else {
                    sLastLevelChange = SystemClock.elapsedRealtime();
                }
            }
        } else {
            sLevel = 1.0d;
            sCharging = true;
            sRemainingTime = 0.0d;
        }
        if (sNotificationsEnabled) {
            if (zIsCharging == isCharging() && level == getLevel()) {
                return;
            }
            onBatteryChange(getLevel(), isCharging(), getRemainingTime());
        }
    }

    public static boolean isCharging() {
        return sCharging;
    }

    public static double getLevel() {
        return sLevel;
    }

    public static double getRemainingTime() {
        return sRemainingTime;
    }

    public static void enableNotifications() {
        sNotificationsEnabled = true;
    }

    public static void disableNotifications() {
        sNotificationsEnabled = false;
    }

    public static double[] getCurrentInformation(Context context) {
        if (!getInstance().mIsEnabled) {
            getInstance().start(context);
        }
        return new double[]{getLevel(), isCharging() ? 1.0d : 0.0d, getRemainingTime()};
    }
}
