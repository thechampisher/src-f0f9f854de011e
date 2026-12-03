package com.google.android.gms.internal.ads;

import com.google.android.gms.common.ConnectionResult;
import com.google.android.gms.common.internal.BaseGmsClient;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzbgb implements BaseGmsClient.BaseOnConnectionFailedListener {
    final /* synthetic */ zzbgc zza;

    zzbgb(zzbgc zzbgcVar) {
        Objects.requireNonNull(zzbgcVar);
        this.zza = zzbgcVar;
    }

    @Override // com.google.android.gms.common.internal.BaseGmsClient.BaseOnConnectionFailedListener
    public final void onConnectionFailed(ConnectionResult connectionResult) {
        zzbgc zzbgcVar = this.zza;
        synchronized (zzbgcVar.zzh()) {
            zzbgcVar.zzk(null);
            if (zzbgcVar.zzi() != null) {
                zzbgcVar.zzj(null);
            }
            zzbgcVar.zzh().notifyAll();
        }
    }
}
