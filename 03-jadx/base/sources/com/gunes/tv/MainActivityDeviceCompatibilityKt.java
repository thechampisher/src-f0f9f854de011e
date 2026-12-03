package com.gunes.tv;

import android.app.ActivityManager;
import android.content.Context;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.os.Build;
import android.util.Log;
import android.widget.Button;
import androidx.appcompat.app.AlertDialog;
import java.util.Arrays;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.StringCompanionObject;

/* JADX INFO: compiled from: MainActivityDeviceCompatibility.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000(\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0006\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\u001a\f\u0010\u0004\u001a\u00020\u0005*\u00020\u0006H\u0000\u001a\u0010\u0010\u0007\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\nH\u0002\u001a\u0014\u0010\u000b\u001a\u00020\u0005*\u00020\u00062\u0006\u0010\f\u001a\u00020\rH\u0002\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0002\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0003\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000¨\u0006\u000e"}, d2 = {"TAG", "", "PREFS_DEVICE_COMPAT", "KEY_WARNED_LOW_SPEC", "checkDeviceCompatibilityWarningIfNeeded", "", "Lcom/gunes/tv/MainActivity;", "getTotalDeviceRamGb", "", "context", "Landroid/content/Context;", "showDeviceCompatibilityDialog", "prefs", "Landroid/content/SharedPreferences;", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class MainActivityDeviceCompatibilityKt {
    private static final String KEY_WARNED_LOW_SPEC = "warned_low_spec_device";
    private static final String PREFS_DEVICE_COMPAT = "device_compatibility_prefs";
    private static final String TAG = "DeviceCompatibility";

    public static final void checkDeviceCompatibilityWarningIfNeeded(MainActivity mainActivity) {
        Intrinsics.checkNotNullParameter(mainActivity, "<this>");
        boolean z = false;
        SharedPreferences sharedPreferences = mainActivity.getSharedPreferences(PREFS_DEVICE_COMPAT, 0);
        if (sharedPreferences.getBoolean(KEY_WARNED_LOW_SPEC, false)) {
            return;
        }
        boolean z2 = Build.VERSION.SDK_INT < 28;
        double totalDeviceRamGb = getTotalDeviceRamGb(mainActivity);
        if (0.1d <= totalDeviceRamGb && totalDeviceRamGb <= 1.7d) {
            z = true;
        }
        String tag = mainActivity.getTAG();
        int i = Build.VERSION.SDK_INT;
        StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
        String str = String.format("%.2f", Arrays.copyOf(new Object[]{Double.valueOf(totalDeviceRamGb)}, 1));
        Intrinsics.checkNotNullExpressionValue(str, "format(...)");
        Log.d(tag, "Cihaz özellikleri: Android SDK=" + i + ", Total RAM=" + str + " GB, Uyarı gerekli=" + z2 + " || " + z);
        if (z2 || z) {
            Intrinsics.checkNotNull(sharedPreferences);
            showDeviceCompatibilityDialog(mainActivity, sharedPreferences);
        }
    }

    private static final double getTotalDeviceRamGb(Context context) {
        try {
            Object systemService = context.getSystemService("activity");
            ActivityManager activityManager = systemService instanceof ActivityManager ? (ActivityManager) systemService : null;
            if (activityManager == null) {
                return 2.0d;
            }
            ActivityManager.MemoryInfo memoryInfo = new ActivityManager.MemoryInfo();
            activityManager.getMemoryInfo(memoryInfo);
            return memoryInfo.totalMem / 1.073741824E9d;
        } catch (Exception e) {
            Log.w(TAG, "Cihaz RAM miktarı okunamadı: " + e.getMessage());
            return 2.0d;
        }
    }

    private static final void showDeviceCompatibilityDialog(MainActivity mainActivity, final SharedPreferences sharedPreferences) {
        if (mainActivity.isFinishing() || mainActivity.isDestroyed()) {
            return;
        }
        final AlertDialog alertDialogCreate = new AlertDialog.Builder(mainActivity).setTitle(R.string.device_compat_warning_title).setMessage(R.string.device_compat_warning_message).setPositiveButton(R.string.device_compat_warning_button, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.MainActivityDeviceCompatibilityKt$$ExternalSyntheticLambda0
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                MainActivityDeviceCompatibilityKt.showDeviceCompatibilityDialog$lambda$0(sharedPreferences, dialogInterface, i);
            }
        }).setCancelable(false).create();
        Intrinsics.checkNotNullExpressionValue(alertDialogCreate, "create(...)");
        alertDialogCreate.setOnShowListener(new DialogInterface.OnShowListener() { // from class: com.gunes.tv.MainActivityDeviceCompatibilityKt$$ExternalSyntheticLambda1
            @Override // android.content.DialogInterface.OnShowListener
            public final void onShow(DialogInterface dialogInterface) {
                MainActivityDeviceCompatibilityKt.showDeviceCompatibilityDialog$lambda$1(alertDialogCreate, dialogInterface);
            }
        });
        alertDialogCreate.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showDeviceCompatibilityDialog$lambda$0(SharedPreferences sharedPreferences, DialogInterface dialogInterface, int i) {
        sharedPreferences.edit().putBoolean(KEY_WARNED_LOW_SPEC, true).apply();
        dialogInterface.dismiss();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showDeviceCompatibilityDialog$lambda$1(AlertDialog alertDialog, DialogInterface dialogInterface) {
        Button button = alertDialog.getButton(-1);
        if (button != null) {
            button.setFocusable(true);
            button.setFocusableInTouchMode(true);
            button.requestFocus();
        }
    }
}
