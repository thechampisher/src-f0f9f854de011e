package com.google.android.gms.internal.ads;

import com.google.android.gms.common.ConnectionResult;
import com.google.android.gms.common.internal.BaseGmsClient;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzbgp implements BaseGmsClient.BaseOnConnectionFailedListener {
    final /* synthetic */ zzcfb zza;
    final /* synthetic */ zzbgq zzb;

    zzbgp(zzbgq zzbgqVar, zzcfb zzcfbVar) {
        this.zza = zzcfbVar;
        Objects.requireNonNull(zzbgqVar);
        this.zzb = zzbgqVar;
    }

    @Override // com.google.android.gms.common.internal.BaseGmsClient.BaseOnConnectionFailedListener
    public final void onConnectionFailed(ConnectionResult connectionResult) {
        synchronized (this.zzb.zzf()) {
            this.zza.zzd(new RuntimeException("Connection failed."));
        }
    }
}
