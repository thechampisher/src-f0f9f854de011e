package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzfsu implements Runnable {
    final /* synthetic */ long zza;
    final /* synthetic */ com.google.android.gms.ads.internal.client.zzdx zzb;
    final /* synthetic */ zzftc zzc;

    zzfsu(zzftc zzftcVar, long j, com.google.android.gms.ads.internal.client.zzdx zzdxVar) {
        this.zza = j;
        this.zzb = zzdxVar;
        Objects.requireNonNull(zzftcVar);
        this.zzc = zzftcVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        zzftc zzftcVar = this.zzc;
        if (zzftcVar.zzJ() != null) {
            zzfsg zzfsgVarZzJ = zzftcVar.zzJ();
            long j = this.zza;
            com.google.android.gms.ads.internal.client.zzdx zzdxVar = this.zzb;
            zzfsgVarZzJ.zzi(j, zzftc.zzY(zzdxVar), zzftcVar.zzL(), zzftcVar.zze.zzd, zzftcVar.zzp(), zzftcVar.zzI());
        }
    }
}
