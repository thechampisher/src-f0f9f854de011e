package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfgs implements zzfhb {
    private final zzfhb zza;
    private zzdbe zzb;

    public zzfgs(zzfhb zzfhbVar) {
        this.zza = zzfhbVar;
    }

    @Override // com.google.android.gms.internal.ads.zzfhb
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final synchronized zzdbe zzd() {
        return this.zzb;
    }

    @Override // com.google.android.gms.internal.ads.zzfhb
    public final /* bridge */ /* synthetic */ ListenableFuture zzc(zzfhc zzfhcVar, zzfha zzfhaVar, Object obj) {
        return zzb(zzfhcVar, zzfhaVar, null);
    }

    public final synchronized ListenableFuture zzb(zzfhc zzfhcVar, zzfha zzfhaVar, zzdbe zzdbeVar) {
        zzcai zzcaiVar;
        this.zzb = zzdbeVar;
        if (zzdbeVar == null || (zzcaiVar = zzfhcVar.zza) == null) {
            return ((zzfgr) this.zza).zzb(zzfhcVar, zzfhaVar, zzdbeVar);
        }
        zzcyc zzcycVarZza = zzdbeVar.zza();
        return zzcycVarZza.zzc(zzcycVarZza.zza(zzhav.zza(zzcaiVar)));
    }
}
