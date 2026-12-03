package com.gunes.tv;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.os.IBinder;
import android.util.Log;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: VpnConnectionManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000'\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0004*\u0001\t\bÇ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0018\u0010\u000b\u001a\u00020\u00072\u0006\u0010\f\u001a\u00020\r2\b\b\u0002\u0010\u000e\u001a\u00020\u0007J\u0018\u0010\u000f\u001a\u00020\u00072\u0006\u0010\f\u001a\u00020\r2\b\b\u0002\u0010\u000e\u001a\u00020\u0007J\u0006\u0010\u0010\u001a\u00020\u0007R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\b\u001a\u00020\tX\u0082\u0004¢\u0006\u0004\n\u0002\u0010\n¨\u0006\u0011"}, d2 = {"Lcom/gunes/tv/VpnConnectionManager;", "", "<init>", "()V", "TAG", "", "isBound", "", "connection", "com/gunes/tv/VpnConnectionManager$connection$1", "Lcom/gunes/tv/VpnConnectionManager$connection$1;", "bindVpn", "context", "Landroid/content/Context;", "showToast", "unbindVpn", "isConnected", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class VpnConnectionManager {
    private static final String TAG = "VpnConnectionManager";
    private static volatile boolean isBound;
    public static final VpnConnectionManager INSTANCE = new VpnConnectionManager();
    private static final VpnConnectionManager$connection$1 connection = new ServiceConnection() { // from class: com.gunes.tv.VpnConnectionManager$connection$1
        @Override // android.content.ServiceConnection
        public void onServiceConnected(ComponentName name, IBinder service) {
            VpnConnectionManager vpnConnectionManager = VpnConnectionManager.INSTANCE;
            VpnConnectionManager.isBound = true;
            Log.d("VpnConnectionManager", "Güneş DNS servisine başarıyla bağlandı (Bound).");
        }

        @Override // android.content.ServiceConnection
        public void onServiceDisconnected(ComponentName name) {
            VpnConnectionManager vpnConnectionManager = VpnConnectionManager.INSTANCE;
            VpnConnectionManager.isBound = false;
            Log.w("VpnConnectionManager", "Güneş DNS servisiyle bağlantı koptu.");
        }
    };
    public static final int $stable = 8;

    private VpnConnectionManager() {
    }

    public static /* synthetic */ boolean bindVpn$default(VpnConnectionManager vpnConnectionManager, Context context, boolean z, int i, Object obj) {
        if ((i & 2) != 0) {
            z = false;
        }
        return vpnConnectionManager.bindVpn(context, z);
    }

    public final boolean bindVpn(Context context, boolean showToast) {
        Intrinsics.checkNotNullParameter(context, "context");
        if (isBound) {
            Log.d(TAG, "VPN zaten bağlı durumda.");
            return true;
        }
        Context applicationContext = context.getApplicationContext();
        Intrinsics.checkNotNull(applicationContext);
        if (VpnHelperKt.isVpnBindingServiceAvailable(applicationContext)) {
            Intent intent = new Intent(VpnConstants.ACTION_BIND_VPN);
            intent.setComponent(new ComponentName(VpnConstants.VPN_PACKAGE_NAME, VpnConstants.VPN_BINDING_SERVICE_CLASS));
            intent.putExtra(VpnConstants.AUTH_TOKEN_KEY, VpnConstants.AUTH_TOKEN_VALUE);
            try {
                if (applicationContext.bindService(intent, connection, 1)) {
                    isBound = true;
                    Log.d(TAG, "bindService başarılı oldu. Yaşam döngüsü bağlandı.");
                    return true;
                }
                Log.w(TAG, "bindService false döndü, eski broadcast fallback deneniyor.");
            } catch (Exception e) {
                Log.e(TAG, "bindService çağrısında hata: " + e.getMessage(), e);
            }
        } else {
            Log.d(TAG, "VpnBindingService bulunamadı, eski broadcast yöntemiyle başlatılıyor.");
        }
        return VpnHelperKt.startVpnService(applicationContext, showToast);
    }

    public static /* synthetic */ boolean unbindVpn$default(VpnConnectionManager vpnConnectionManager, Context context, boolean z, int i, Object obj) {
        if ((i & 2) != 0) {
            z = false;
        }
        return vpnConnectionManager.unbindVpn(context, z);
    }

    public final boolean unbindVpn(Context context, boolean showToast) {
        Intrinsics.checkNotNullParameter(context, "context");
        Context applicationContext = context.getApplicationContext();
        if (isBound) {
            try {
                try {
                    applicationContext.unbindService(connection);
                    Log.d(TAG, "unbindService başarıyla çağrıldı.");
                } catch (Exception e) {
                    Log.e(TAG, "unbindService çağrısında hata: " + e.getMessage(), e);
                }
                isBound = false;
            } catch (Throwable th) {
                isBound = false;
                throw th;
            }
        }
        Intrinsics.checkNotNull(applicationContext);
        return VpnHelperKt.stopVpnService(applicationContext, showToast);
    }

    public final boolean isConnected() {
        return isBound;
    }
}
