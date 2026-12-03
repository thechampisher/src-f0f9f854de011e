package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfgr implements zzfhb {
    private zzdbe zza;

    @Override // com.google.android.gms.internal.ads.zzfhb
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final synchronized zzdbe zzd() {
        return this.zza;
    }

    @Override // com.google.android.gms.internal.ads.zzfhb
    public final /* bridge */ /* synthetic */ ListenableFuture zzc(zzfhc zzfhcVar, zzfha zzfhaVar, Object obj) {
        return zzb(zzfhcVar, zzfhaVar, null);
    }

    public final synchronized ListenableFuture zzb(zzfhc zzfhcVar, zzfha zzfhaVar, zzdbe zzdbeVar) {
        zzcyc zzcycVarZza;
        try {
            if (zzdbeVar != null) {
                this.zza = zzdbeVar;
            } else {
                this.zza = (zzdbe) zzfhaVar.zza(zzfhcVar.zzb).zzh();
            }
            zzcycVarZza = this.zza.zza();
        } catch (Throwable th) {
            throw th;
        }
        return zzcycVarZza.zzc(zzcycVarZza.zzb());
    }
}
