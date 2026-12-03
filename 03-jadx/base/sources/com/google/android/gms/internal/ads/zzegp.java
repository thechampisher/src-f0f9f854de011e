package com.google.android.gms.internal.ads;

import android.os.RemoteException;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzegp implements zzefb {
    final /* synthetic */ zzegs zza;

    zzegp(zzegs zzegsVar) {
        Objects.requireNonNull(zzegsVar);
        this.zza = zzegsVar;
    }

    @Override // com.google.android.gms.internal.ads.zzefb
    public final void zza() {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzpA)).booleanValue()) {
            zzdyp zzdypVarZza = this.zza.zzd().zza();
            zzdypVarZza.zzc("action", "ptard");
            zzdypVarZza.zzc("ptard", "r");
            zzdypVarZza.zzd();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzefb
    public final void zzb(RemoteException remoteException) {
        this.zza.zzc();
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzpB)).booleanValue()) {
            com.google.android.gms.ads.internal.zzt.zzh().zzg(remoteException, "Preconnect Remote");
        }
    }
}
