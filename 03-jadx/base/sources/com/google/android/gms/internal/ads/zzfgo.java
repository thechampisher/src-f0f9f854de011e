package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;
import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfgo implements zzfhb {
    private final zzfls zza;
    private final Executor zzb;
    private final zzhas zzc = new zzfgl(this);

    public zzfgo(zzfls zzflsVar, Executor executor) {
        this.zza = zzflsVar;
        this.zzb = executor;
    }

    public final ListenableFuture zza(zzfhc zzfhcVar, zzfha zzfhaVar, final zzdbe zzdbeVar) {
        zzfls zzflsVar = this.zza;
        Executor executor = this.zzb;
        return (zzhan) zzhav.zzg((zzhan) zzhav.zzj(zzhan.zzw(new zzfgx(zzflsVar, zzdbeVar, executor).zza()), new zzhad() { // from class: com.google.android.gms.internal.ads.zzfgm
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) {
                return this.zza.zzb(zzdbeVar, (zzfgv) obj);
            }
        }, executor), Exception.class, new zzfgk(this), executor);
    }

    final /* synthetic */ ListenableFuture zzb(zzdbe zzdbeVar, zzfgv zzfgvVar) {
        zzfls zzflsVar = this.zza;
        zzfmc zzfmcVar = zzfgvVar.zzb;
        zzcai zzcaiVar = zzfgvVar.zza;
        zzfmb zzfmbVarZza = zzflsVar.zza(zzfmcVar);
        if (zzfmbVarZza != null && zzcaiVar != null) {
            zzhav.zzr(zzdbeVar.zza().zzf(zzcaiVar), this.zzc, this.zzb);
        }
        return zzhav.zza(new zzfgn(zzfmcVar, zzcaiVar, zzfmbVarZza));
    }

    @Override // com.google.android.gms.internal.ads.zzfhb
    public final /* bridge */ /* synthetic */ ListenableFuture zzc(zzfhc zzfhcVar, zzfha zzfhaVar, Object obj) {
        return zza(zzfhcVar, zzfhaVar, null);
    }

    @Override // com.google.android.gms.internal.ads.zzfhb
    public final /* bridge */ /* synthetic */ Object zzd() {
        return null;
    }
}
