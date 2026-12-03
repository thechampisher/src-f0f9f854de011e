package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;
import java.util.Objects;
import java.util.concurrent.Executor;
import java.util.concurrent.TimeUnit;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcyc {
    private final zzeex zza;
    private final zzfkd zzb;
    private final zzfop zzc;
    private final zzcqw zzd;
    private final zzeop zze;
    private final zzdhl zzf;
    private zzfjv zzg;
    private final zzegi zzh;
    private final zzdbb zzi;
    private final Executor zzj;
    private final zzeft zzk;
    private final zzelc zzl;

    zzcyc(zzeex zzeexVar, zzfkd zzfkdVar, zzfop zzfopVar, zzcqw zzcqwVar, zzeop zzeopVar, zzdhl zzdhlVar, zzfjv zzfjvVar, zzegi zzegiVar, zzdbb zzdbbVar, Executor executor, zzeft zzeftVar, zzelc zzelcVar) {
        this.zza = zzeexVar;
        this.zzb = zzfkdVar;
        this.zzc = zzfopVar;
        this.zzd = zzcqwVar;
        this.zze = zzeopVar;
        this.zzf = zzdhlVar;
        this.zzg = zzfjvVar;
        this.zzh = zzegiVar;
        this.zzi = zzdbbVar;
        this.zzj = executor;
        this.zzk = zzeftVar;
        this.zzl = zzelcVar;
    }

    public final ListenableFuture zza(ListenableFuture listenableFuture) {
        if (this.zzg != null) {
            zzfop zzfopVar = this.zzc;
            zzfoj zzfojVar = zzfoj.SERVER_TRANSACTION;
            Objects.requireNonNull(zzfopVar);
            return zzfoa.zza(zzhav.zza(this.zzg), zzfojVar, zzfopVar).zzi();
        }
        com.google.android.gms.ads.internal.zzt.zzj().zzb();
        zzfog zzfogVarZza = this.zzc.zza(zzfoj.SERVER_TRANSACTION, listenableFuture);
        final zzeft zzeftVar = this.zzk;
        Objects.requireNonNull(zzeftVar);
        return zzfogVarZza.zzc(new zzhad() { // from class: com.google.android.gms.internal.ads.zzcyb
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) {
                return zzeftVar.zza((zzcai) obj);
            }
        }).zzi();
    }

    public final ListenableFuture zzb() {
        zzfkd zzfkdVar = this.zzb;
        if (!zzfkdVar.zzv) {
            com.google.android.gms.ads.internal.client.zzm zzmVar = zzfkdVar.zzd;
            if (zzmVar.zzx != null || zzmVar.zzs != null) {
                zzfop zzfopVar = this.zzc;
                zzfoj zzfojVar = zzfoj.PRELOADED_LOADER;
                Objects.requireNonNull(zzfopVar);
                return zzfoa.zza(this.zza.zza(), zzfojVar, zzfopVar).zzi();
            }
        }
        return zza(this.zzi.zzb());
    }

    public final ListenableFuture zzc(ListenableFuture listenableFuture) {
        zzfog zzfogVarZzc = this.zzc.zza(zzfoj.RENDERER, listenableFuture).zzb(new zzfnp() { // from class: com.google.android.gms.internal.ads.zzcya
            @Override // com.google.android.gms.internal.ads.zzfnp
            public final /* synthetic */ Object zza(Object obj) throws Exception {
                zzfjv zzfjvVar = (zzfjv) obj;
                this.zza.zzi(zzfjvVar);
                return zzfjvVar;
            }
        }).zzc(this.zze);
        if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgC)).booleanValue()) {
            zzfogVarZzc = zzfogVarZzc.zzh(((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgD)).intValue(), TimeUnit.SECONDS);
        }
        return zzfogVarZzc.zzi();
    }

    public final zzdhl zzd() {
        return this.zzf;
    }

    public final ListenableFuture zze(final zzflz zzflzVar) {
        zzfnw zzfnwVarZzi = this.zzc.zza(zzfoj.GET_CACHE_KEY, this.zzi.zzb()).zzc(new zzhad() { // from class: com.google.android.gms.internal.ads.zzcxz
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) {
                return this.zza.zzj(zzflzVar, (zzcai) obj);
            }
        }).zzi();
        zzhav.zzr(zzfnwVarZzi, new zzcxx(this), this.zzj);
        return zzfnwVarZzi;
    }

    public final ListenableFuture zzf(zzcai zzcaiVar) {
        zzfnw zzfnwVarZzi = this.zzc.zza(zzfoj.NOTIFY_CACHE_HIT, this.zzh.zzb(zzcaiVar)).zzi();
        zzhav.zzr(zzfnwVarZzi, new zzcxy(this), this.zzj);
        return zzfnwVarZzi;
    }

    public final com.google.android.gms.ads.internal.client.zze zzg(Throwable th) {
        return zzflf.zzb(th, this.zzl);
    }

    public final void zzh(zzfjv zzfjvVar) {
        this.zzg = zzfjvVar;
    }

    final /* synthetic */ zzfjv zzi(zzfjv zzfjvVar) throws Exception {
        this.zzd.zza(zzfjvVar);
        return zzfjvVar;
    }

    final /* synthetic */ ListenableFuture zzj(zzflz zzflzVar, zzcai zzcaiVar) {
        zzcaiVar.zzi = zzflzVar;
        return this.zzh.zza(zzcaiVar);
    }

    final /* synthetic */ zzdhl zzk() {
        return this.zzf;
    }
}
