package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;
import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfgi implements zzfhb {
    private final zzfhb zza;
    private final zzfhb zzb;
    private final zzfmo zzc;
    private final String zzd;
    private zzdbe zze;
    private final Executor zzf;

    public zzfgi(zzfhb zzfhbVar, zzfhb zzfhbVar2, zzfmo zzfmoVar, String str, Executor executor) {
        this.zza = zzfhbVar;
        this.zzb = zzfhbVar2;
        this.zzc = zzfmoVar;
        this.zzd = str;
        this.zzf = executor;
    }

    private final ListenableFuture zzg(zzfmb zzfmbVar, zzfhc zzfhcVar) {
        zzdbe zzdbeVar = zzfmbVar.zza;
        this.zze = zzdbeVar;
        if (zzfmbVar.zzc != null) {
            if (zzdbeVar.zzc() != null) {
                zzfmbVar.zzc.zzp().zzv(zzfmbVar.zza.zzc());
            }
            return zzhav.zza(zzfmbVar.zzc);
        }
        zzdbeVar.zza().zzh(zzfmbVar.zzb);
        return ((zzfgs) this.zza).zzb(zzfhcVar, null, zzfmbVar.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzfhb
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final synchronized zzdbe zzd() {
        return this.zze;
    }

    public final synchronized ListenableFuture zzb(final zzfhc zzfhcVar, final zzfha zzfhaVar, zzdbe zzdbeVar) {
        zzdbd zzdbdVarZza = zzfhaVar.zza(zzfhcVar.zzb);
        zzdbdVarZza.zzi(new zzfgj(this.zzd));
        final zzdbe zzdbeVar2 = (zzdbe) zzdbdVarZza.zzh();
        zzdbeVar2.zzb();
        zzdbeVar2.zzb();
        com.google.android.gms.ads.internal.client.zzm zzmVar = zzdbeVar2.zzb().zzd;
        if (zzmVar.zzs == null && zzmVar.zzx == null) {
            zzfkd zzfkdVarZzb = zzdbeVar2.zzb();
            com.google.android.gms.ads.internal.client.zzm zzmVar2 = zzfkdVarZzb.zzd;
            String str = zzfkdVarZzb.zzg;
            com.google.android.gms.ads.internal.client.zzx zzxVar = zzfkdVarZzb.zzk;
            Executor executor = this.zzf;
            final zzfgh zzfghVar = new zzfgh(zzfhaVar, zzfhcVar, zzmVar2, str, executor, zzxVar, null);
            return (zzhan) zzhav.zzj(zzhan.zzw(((zzfgo) this.zzb).zza(zzfhcVar, zzfhaVar, zzdbeVar2)), new zzhad() { // from class: com.google.android.gms.internal.ads.zzfgg
                @Override // com.google.android.gms.internal.ads.zzhad
                public final /* synthetic */ ListenableFuture zza(Object obj) {
                    return this.zza.zze(zzfhcVar, zzfghVar, zzfhaVar, zzdbeVar2, (zzfgn) obj);
                }
            }, executor);
        }
        this.zze = zzdbeVar2;
        return ((zzfgs) this.zza).zzb(zzfhcVar, zzfhaVar, zzdbeVar2);
    }

    @Override // com.google.android.gms.internal.ads.zzfhb
    public final /* bridge */ /* synthetic */ ListenableFuture zzc(zzfhc zzfhcVar, zzfha zzfhaVar, Object obj) {
        return zzb(zzfhcVar, zzfhaVar, null);
    }

    final /* synthetic */ ListenableFuture zze(zzfhc zzfhcVar, zzfgh zzfghVar, zzfha zzfhaVar, zzdbe zzdbeVar, zzfgn zzfgnVar) {
        if (zzfgnVar != null) {
            zzfgh zzfghVar2 = new zzfgh(zzfghVar.zza, zzfghVar.zzb, zzfghVar.zzc, zzfghVar.zzd, zzfghVar.zze, zzfghVar.zzf, zzfgnVar.zza);
            zzfmb zzfmbVar = zzfgnVar.zzc;
            if (zzfmbVar != null) {
                this.zze = null;
                this.zzc.zza(zzfghVar2);
                return zzg(zzfmbVar, zzfhcVar);
            }
            zzfmo zzfmoVar = this.zzc;
            ListenableFuture listenableFutureZzb = zzfmoVar.zzb(zzfghVar2);
            if (listenableFutureZzb != null) {
                this.zze = null;
                return zzhav.zzj(listenableFutureZzb, new zzhad() { // from class: com.google.android.gms.internal.ads.zzfgf
                    @Override // com.google.android.gms.internal.ads.zzhad
                    public final /* synthetic */ ListenableFuture zza(Object obj) {
                        return this.zza.zzf((zzfmk) obj);
                    }
                }, this.zzf);
            }
            zzfmoVar.zza(zzfghVar2);
            zzfhcVar = new zzfhc(zzfhcVar.zzb, zzfgnVar.zzb);
        }
        ListenableFuture listenableFutureZzb2 = ((zzfgs) this.zza).zzb(zzfhcVar, zzfhaVar, zzdbeVar);
        this.zze = zzdbeVar;
        return listenableFutureZzb2;
    }

    final /* synthetic */ ListenableFuture zzf(zzfmk zzfmkVar) throws zzedi {
        zzfmb zzfmbVar;
        zzfmm zzfmmVar;
        if (zzfmkVar == null || (zzfmbVar = zzfmkVar.zza) == null || (zzfmmVar = zzfmkVar.zzb) == null) {
            throw new zzedi(1, "Empty prefetch");
        }
        zzbha.zzb.zzc zzcVarZzs = zzbha.zzb.zzs();
        zzbha.zzb.zza.C0108zza c0108zzaZzs = zzbha.zzb.zza.zzs();
        c0108zzaZzs.zzc(zzbha.zzb.zzd.IN_MEMORY);
        c0108zzaZzs.zzg(zzbha.zzb.zze.zzs());
        zzcVarZzs.zzh(c0108zzaZzs);
        zzfmbVar.zza.zza().zzd().zzl(zzcVarZzs.zzbu());
        return zzg(zzfmbVar, ((zzfgh) zzfmmVar).zzb);
    }
}
