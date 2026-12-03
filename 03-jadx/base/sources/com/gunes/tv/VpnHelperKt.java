package com.gunes.tv;

import android.app.UiModeManager;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.os.Build;
import android.util.Log;
import android.widget.Toast;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: VpnHelper.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u001e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0007\n\u0002\u0010\u0002\n\u0002\b\u0003\u001a\u000e\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003\u001a\u000e\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0002\u001a\u00020\u0003\u001a\u000e\u0010\u0006\u001a\u00020\u00052\u0006\u0010\u0002\u001a\u00020\u0003\u001a\u000e\u0010\u0007\u001a\u00020\u00052\u0006\u0010\u0002\u001a\u00020\u0003\u001a\u0018\u0010\b\u001a\u00020\u00052\u0006\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\t\u001a\u00020\u0005\u001a\u0018\u0010\n\u001a\u00020\u00052\u0006\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\t\u001a\u00020\u0005\u001a\u000e\u0010\u000b\u001a\u00020\u00052\u0006\u0010\u0002\u001a\u00020\u0003\u001a\u0016\u0010\f\u001a\u00020\r2\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u000e\u001a\u00020\u0005\u001a\u000e\u0010\u000f\u001a\u00020\u00052\u0006\u0010\u0002\u001a\u00020\u0003¨\u0006\u0010"}, d2 = {"getVpnControlAvailability", "Lcom/gunes/tv/VpnControlAvailability;", "context", "Landroid/content/Context;", "isVpnAppInstalled", "", "isVpnControlReceiverAvailable", "isVpnBindingServiceAvailable", "startVpnService", "showToast", "stopVpnService", "isVpnActivatedInPrefs", "setVpnActivatedInPrefs", "", "activated", "isTvDevice", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class VpnHelperKt {
    public static final VpnControlAvailability getVpnControlAvailability(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        if (!isVpnAppInstalled(context)) {
            return VpnControlAvailability.APP_MISSING;
        }
        if (!isVpnControlReceiverAvailable(context)) {
            return VpnControlAvailability.RECEIVER_MISSING;
        }
        return VpnControlAvailability.READY;
    }

    public static final boolean isVpnAppInstalled(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        try {
            if (Build.VERSION.SDK_INT >= 33) {
                context.getPackageManager().getPackageInfo(VpnConstants.VPN_PACKAGE_NAME, PackageManager.PackageInfoFlags.of(0L));
                return true;
            }
            context.getPackageManager().getPackageInfo(VpnConstants.VPN_PACKAGE_NAME, 0);
            return true;
        } catch (PackageManager.NameNotFoundException unused) {
            return false;
        }
    }

    public static final boolean isVpnControlReceiverAvailable(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        ComponentName componentName = new ComponentName(VpnConstants.VPN_PACKAGE_NAME, VpnConstants.VPN_RECEIVER_CLASS);
        try {
            if (Build.VERSION.SDK_INT >= 33) {
                context.getPackageManager().getReceiverInfo(componentName, PackageManager.ComponentInfoFlags.of(0L));
                return true;
            }
            context.getPackageManager().getReceiverInfo(componentName, 0);
            return true;
        } catch (PackageManager.NameNotFoundException unused) {
            return false;
        }
    }

    public static final boolean isVpnBindingServiceAvailable(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        ComponentName componentName = new ComponentName(VpnConstants.VPN_PACKAGE_NAME, VpnConstants.VPN_BINDING_SERVICE_CLASS);
        try {
            if (Build.VERSION.SDK_INT >= 33) {
                context.getPackageManager().getServiceInfo(componentName, PackageManager.ComponentInfoFlags.of(0L));
                return true;
            }
            context.getPackageManager().getServiceInfo(componentName, 0);
            return true;
        } catch (PackageManager.NameNotFoundException unused) {
            return false;
        }
    }

    public static /* synthetic */ boolean startVpnService$default(Context context, boolean z, int i, Object obj) {
        if ((i & 2) != 0) {
            z = true;
        }
        return startVpnService(context, z);
    }

    public static final boolean startVpnService(Context context, boolean z) {
        Intrinsics.checkNotNullParameter(context, "context");
        Log.d("MainActivity", "VPN Başlatma sinyali hazırlanıyor.");
        if (getVpnControlAvailability(context) != VpnControlAvailability.READY) {
            Log.e("MainActivity", "VPN başlatma sinyali gönderilemedi: Güneş DNS kontrol receiver'ı erişilebilir değil.");
            if (z) {
                Toast.makeText(context, context.getString(R.string.toast_vpn_control_unavailable), 1).show();
            }
            return false;
        }
        ComponentName componentName = new ComponentName(VpnConstants.VPN_PACKAGE_NAME, VpnConstants.VPN_RECEIVER_CLASS);
        Intent intent = new Intent(VpnConstants.ACTION_START_VPN);
        intent.setComponent(componentName);
        intent.addFlags(32);
        intent.addFlags(268435456);
        intent.putExtra(VpnConstants.AUTH_TOKEN_KEY, VpnConstants.AUTH_TOKEN_VALUE);
        try {
            context.sendBroadcast(intent);
            if (z) {
                Toast.makeText(context, context.getString(R.string.toast_vpn_starting), 0).show();
            }
            Log.d("MainActivity", "VPN Başlatma sinyali gönderildi: app.sundnsguard.intent.action.START_VPN");
            return true;
        } catch (Exception e) {
            Log.e("MainActivity", "VPN Başlatılamadı: " + e.getMessage());
            if (z) {
                Toast.makeText(context, context.getString(R.string.toast_vpn_control_unavailable), 1).show();
            }
            return false;
        }
    }

    public static /* synthetic */ boolean stopVpnService$default(Context context, boolean z, int i, Object obj) {
        if ((i & 2) != 0) {
            z = true;
        }
        return stopVpnService(context, z);
    }

    public static final boolean stopVpnService(Context context, boolean z) {
        Intrinsics.checkNotNullParameter(context, "context");
        Log.d("MainActivity", "VPN Durdurma sinyali hazırlanıyor.");
        if (!isVpnControlReceiverAvailable(context)) {
            Log.w("MainActivity", "VPN durdurma sinyali atlandı: Güneş DNS kontrol receiver'ı erişilebilir değil.");
            return false;
        }
        ComponentName componentName = new ComponentName(VpnConstants.VPN_PACKAGE_NAME, VpnConstants.VPN_RECEIVER_CLASS);
        Intent intent = new Intent(VpnConstants.ACTION_STOP_VPN);
        intent.setComponent(componentName);
        intent.addFlags(32);
        intent.addFlags(268435456);
        intent.putExtra(VpnConstants.AUTH_TOKEN_KEY, VpnConstants.AUTH_TOKEN_VALUE);
        try {
            context.sendBroadcast(intent);
            if (z) {
                Toast.makeText(context, context.getString(R.string.toast_vpn_stopping), 0).show();
            }
            Log.d("MainActivity", "VPN Durdurma sinyali gönderildi: app.sundnsguard.intent.action.STOP_VPN");
            return true;
        } catch (Exception e) {
            Log.e("MainActivity", "VPN Durdurulamadı: " + e.getMessage());
            if (z) {
                Toast.makeText(context, context.getString(R.string.toast_vpn_control_unavailable), 1).show();
            }
            return false;
        }
    }

    public static final boolean isVpnActivatedInPrefs(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return context.getSharedPreferences(VpnConstants.PREFS_NAME, 0).getBoolean(VpnConstants.IS_VPN_ACTIVATED_KEY, false);
    }

    public static final void setVpnActivatedInPrefs(Context context, boolean z) {
        Intrinsics.checkNotNullParameter(context, "context");
        context.getSharedPreferences(VpnConstants.PREFS_NAME, 0).edit().putBoolean(VpnConstants.IS_VPN_ACTIVATED_KEY, z).apply();
    }

    public static final boolean isTvDevice(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        Object systemService = context.getSystemService("uimode");
        Intrinsics.checkNotNull(systemService, "null cannot be cast to non-null type android.app.UiModeManager");
        return ((UiModeManager) systemService).getCurrentModeType() == 4;
    }
}
