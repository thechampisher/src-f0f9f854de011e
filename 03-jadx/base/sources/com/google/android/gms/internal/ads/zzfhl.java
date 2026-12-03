package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzfhl implements zzhas {
    final /* synthetic */ zzesw zza;
    final /* synthetic */ zzfpj zzb;
    final /* synthetic */ zzfoz zzc;
    final /* synthetic */ zzdml zzd;
    final /* synthetic */ zzfhn zze;

    zzfhl(zzfhn zzfhnVar, zzesw zzeswVar, zzfpj zzfpjVar, zzfoz zzfozVar, zzdml zzdmlVar) {
        this.zza = zzeswVar;
        this.zzb = zzfpjVar;
        this.zzc = zzfozVar;
        this.zzd = zzdmlVar;
        Objects.requireNonNull(zzfhnVar);
        this.zze = zzfhnVar;
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final void zza(Throwable th) {
        zzfpj zzfpjVar;
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgL)).booleanValue()) {
            com.google.android.gms.ads.internal.util.zze.zzb("Interstitial ad failed to load", th);
        }
        zzdml zzdmlVar = this.zzd;
        final com.google.android.gms.ads.internal.client.zze zzeVarZzg = zzdmlVar.zzb().zzg(th);
        zzfhn zzfhnVar = this.zze;
        synchronized (zzfhnVar) {
            zzfhnVar.zzi(null);
            zzdmlVar.zza().zzdJ(zzeVarZzg);
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzju)).booleanValue()) {
                zzfhnVar.zze().execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzfhi
                    @Override // java.lang.Runnable
                    public final /* synthetic */ void run() {
                        this.zza.zze.zzf().zzdJ(zzeVarZzg);
                    }
                });
                zzfhnVar.zze().execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzfhj
                    @Override // java.lang.Runnable
                    public final /* synthetic */ void run() {
                        this.zza.zze.zzg().zzdJ(zzeVarZzg);
                    }
                });
            }
            zzfla.zza(zzeVarZzg.zza, th, "InterstitialAdLoader.onFailure");
            this.zza.zza();
            if (!((Boolean) zzbjo.zzc.zze()).booleanValue() || (zzfpjVar = this.zzb) == null) {
                zzfpm zzfpmVarZzh = zzfhnVar.zzh();
                zzfoz zzfozVar = this.zzc;
                zzfozVar.zzh(zzeVarZzg);
                zzfozVar.zzj(th);
                zzfozVar.zzd(false);
                zzfpmVarZzh.zzb(zzfozVar.zzm());
            } else {
                zzfpjVar.zzf(zzeVarZzg);
                zzfoz zzfozVar2 = this.zzc;
                zzfozVar2.zzj(th);
                zzfozVar2.zzd(false);
                zzfpjVar.zza(zzfozVar2);
                zzfpjVar.zzh();
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:11:0x0047 A[Catch: all -> 0x00b8, TryCatch #0 {, blocks: (B:5:0x0007, B:6:0x000a, B:8:0x0020, B:9:0x0032, B:11:0x0047, B:12:0x005f, B:14:0x006e, B:16:0x0072, B:18:0x00b6, B:17:0x0092), top: B:23:0x0007 }] */
    /* JADX WARN: Code duplicated, block: B:17:0x0092 A[Catch: all -> 0x00b8, TryCatch #0 {, blocks: (B:5:0x0007, B:6:0x000a, B:8:0x0020, B:9:0x0032, B:11:0x0047, B:12:0x005f, B:14:0x006e, B:16:0x0072, B:18:0x00b6, B:17:0x0092), top: B:23:0x0007 }] */
    /* JADX WARN: Code duplicated, block: B:8:0x0020 A[Catch: all -> 0x00b8, TryCatch #0 {, blocks: (B:5:0x0007, B:6:0x000a, B:8:0x0020, B:9:0x0032, B:11:0x0047, B:12:0x005f, B:14:0x006e, B:16:0x0072, B:18:0x00b6, B:17:0x0092), top: B:23:0x0007 }] */
    @Override // com.google.android.gms.internal.ads.zzhas
    public final /* bridge */ /* synthetic */ void zzb(Object obj) {
        zzbhm zzbhmVar;
        zzfpj zzfpjVar;
        zzfhn zzfhnVar = this.zze;
        zzdle zzdleVar = (zzdle) obj;
        synchronized (zzfhnVar) {
            if (zzdleVar != null) {
                zzdleVar.zzt();
                zzfhnVar.zzi(null);
                zzbhmVar = zzbhv.zzju;
                if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhmVar)).booleanValue()) {
                    zzdfm zzdfmVarZzq = zzdleVar.zzq();
                    zzdfmVarZzq.zza(zzfhnVar.zzf());
                    zzdfmVarZzq.zzd(zzfhnVar.zzg());
                }
                this.zza.zzb(zzdleVar);
                if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhmVar)).booleanValue()) {
                    zzfhnVar.zze().execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzfhk
                        @Override // java.lang.Runnable
                        public final /* synthetic */ void run() {
                            this.zza.zze.zzf().zzg();
                        }
                    });
                    zzfhnVar.zze().execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzfhh
                        @Override // java.lang.Runnable
                        public final /* synthetic */ void run() {
                            this.zza.zze.zzg().zzg();
                        }
                    });
                }
                if (((Boolean) zzbjo.zzc.zze()).booleanValue() || (zzfpjVar = this.zzb) == null) {
                    zzfpm zzfpmVarZzh = zzfhnVar.zzh();
                    zzfoz zzfozVar = this.zzc;
                    zzfozVar.zzg(zzdleVar.zzr().zzb);
                    zzfozVar.zzi(zzdleVar.zzn().zze());
                    zzfozVar.zzd(true);
                    zzfpmVarZzh.zzb(zzfozVar.zzm());
                } else {
                    zzfpjVar.zze(zzdleVar.zzr().zzb);
                    zzfpjVar.zzg(zzdleVar.zzn().zze());
                    zzfoz zzfozVar2 = this.zzc;
                    zzfozVar2.zzd(true);
                    zzfpjVar.zza(zzfozVar2);
                    zzfpjVar.zzh();
                }
            } else {
                zzfhnVar.zzi(null);
                zzbhmVar = zzbhv.zzju;
                if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhmVar)).booleanValue()) {
                    zzdfm zzdfmVarZzq2 = zzdleVar.zzq();
                    zzdfmVarZzq2.zza(zzfhnVar.zzf());
                    zzdfmVarZzq2.zzd(zzfhnVar.zzg());
                }
                this.zza.zzb(zzdleVar);
                if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhmVar)).booleanValue()) {
                    zzfhnVar.zze().execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzfhk
                        @Override // java.lang.Runnable
                        public final /* synthetic */ void run() {
                            this.zza.zze.zzf().zzg();
                        }
                    });
                    zzfhnVar.zze().execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzfhh
                        @Override // java.lang.Runnable
                        public final /* synthetic */ void run() {
                            this.zza.zze.zzg().zzg();
                        }
                    });
                }
                if (((Boolean) zzbjo.zzc.zze()).booleanValue()) {
                    zzfpm zzfpmVarZzh2 = zzfhnVar.zzh();
                    zzfoz zzfozVar3 = this.zzc;
                    zzfozVar3.zzg(zzdleVar.zzr().zzb);
                    zzfozVar3.zzi(zzdleVar.zzn().zze());
                    zzfozVar3.zzd(true);
                    zzfpmVarZzh2.zzb(zzfozVar3.zzm());
                } else {
                    zzfpm zzfpmVarZzh3 = zzfhnVar.zzh();
                    zzfoz zzfozVar4 = this.zzc;
                    zzfozVar4.zzg(zzdleVar.zzr().zzb);
                    zzfozVar4.zzi(zzdleVar.zzn().zze());
                    zzfozVar4.zzd(true);
                    zzfpmVarZzh3.zzb(zzfozVar4.zzm());
                }
            }
            throw th;
        }
    }
}
