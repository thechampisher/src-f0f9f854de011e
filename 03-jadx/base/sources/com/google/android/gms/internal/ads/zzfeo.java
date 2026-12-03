package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzfeo implements zzhas {
    final /* synthetic */ zzesw zza;
    final /* synthetic */ zzfpj zzb;
    final /* synthetic */ zzfoz zzc;
    final /* synthetic */ zzfep zzd;
    final /* synthetic */ zzfes zze;

    zzfeo(zzfes zzfesVar, zzesw zzeswVar, zzfpj zzfpjVar, zzfoz zzfozVar, zzfep zzfepVar) {
        this.zza = zzeswVar;
        this.zzb = zzfpjVar;
        this.zzc = zzfozVar;
        this.zzd = zzfepVar;
        Objects.requireNonNull(zzfesVar);
        this.zze = zzfesVar;
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final void zza(Throwable th) {
        zzfpj zzfpjVar;
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgL)).booleanValue()) {
            com.google.android.gms.ads.internal.util.zze.zzb("App open ad failed to load", th);
        }
        zzfes zzfesVar = this.zze;
        zzcua zzcuaVar = (zzcua) zzfesVar.zzj().zzd();
        final com.google.android.gms.ads.internal.client.zze zzeVarZzb = zzcuaVar == null ? zzflf.zzb(th, null) : zzcuaVar.zza().zzg(th);
        synchronized (zzfesVar) {
            zzfesVar.zzl(null);
            if (zzcuaVar != null) {
                zzcuaVar.zze().zzdJ(zzeVarZzb);
                if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzjt)).booleanValue()) {
                    zzfesVar.zzh().execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzfen
                        @Override // java.lang.Runnable
                        public final /* synthetic */ void run() {
                            this.zza.zze.zzi().zzdJ(zzeVarZzb);
                        }
                    });
                }
            } else {
                zzfesVar.zzi().zzdJ(zzeVarZzb);
                ((zzcua) zzfesVar.zzg(this.zzd).zzh()).zza().zzd().zzo();
            }
            zzfla.zza(zzeVarZzb.zza, th, "AppOpenAdLoader.onFailure");
            this.zza.zza();
            if (!((Boolean) zzbjo.zzc.zze()).booleanValue() || (zzfpjVar = this.zzb) == null) {
                zzfpm zzfpmVarZzk = zzfesVar.zzk();
                zzfoz zzfozVar = this.zzc;
                zzfozVar.zzh(zzeVarZzb);
                zzfozVar.zzj(th);
                zzfozVar.zzd(false);
                zzfpmVarZzk.zzb(zzfozVar.zzm());
            } else {
                zzfpjVar.zzf(zzeVarZzb);
                zzfoz zzfozVar2 = this.zzc;
                zzfozVar2.zzj(th);
                zzfozVar2.zzd(false);
                zzfpjVar.zza(zzfozVar2);
                zzfpjVar.zzh();
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:14:0x0063 A[Catch: all -> 0x0089, TryCatch #0 {, blocks: (B:5:0x0007, B:6:0x000a, B:8:0x0020, B:9:0x002b, B:11:0x003f, B:13:0x0043, B:15:0x0087, B:14:0x0063), top: B:20:0x0007 }] */
    /* JADX WARN: Code duplicated, block: B:8:0x0020 A[Catch: all -> 0x0089, TryCatch #0 {, blocks: (B:5:0x0007, B:6:0x000a, B:8:0x0020, B:9:0x002b, B:11:0x003f, B:13:0x0043, B:15:0x0087, B:14:0x0063), top: B:20:0x0007 }] */
    @Override // com.google.android.gms.internal.ads.zzhas
    public final /* bridge */ /* synthetic */ void zzb(Object obj) {
        zzfpj zzfpjVar;
        zzfes zzfesVar = this.zze;
        zzcwy zzcwyVar = (zzcwy) obj;
        synchronized (zzfesVar) {
            if (zzcwyVar != null) {
                zzcwyVar.zzt();
                zzfesVar.zzl(null);
                if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzjt)).booleanValue()) {
                    zzcwyVar.zzq().zzc(zzfesVar.zzi());
                }
                this.zza.zzb(zzcwyVar);
                if (((Boolean) zzbjo.zzc.zze()).booleanValue() || (zzfpjVar = this.zzb) == null) {
                    zzfpm zzfpmVarZzk = zzfesVar.zzk();
                    zzfoz zzfozVar = this.zzc;
                    zzfozVar.zzg(zzcwyVar.zzr().zzb);
                    zzfozVar.zzi(zzcwyVar.zzn().zze());
                    zzfozVar.zzd(true);
                    zzfpmVarZzk.zzb(zzfozVar.zzm());
                } else {
                    zzfpjVar.zze(zzcwyVar.zzr().zzb);
                    zzfpjVar.zzg(zzcwyVar.zzn().zze());
                    zzfoz zzfozVar2 = this.zzc;
                    zzfozVar2.zzd(true);
                    zzfpjVar.zza(zzfozVar2);
                    zzfpjVar.zzh();
                }
            } else {
                zzfesVar.zzl(null);
                if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzjt)).booleanValue()) {
                    zzcwyVar.zzq().zzc(zzfesVar.zzi());
                }
                this.zza.zzb(zzcwyVar);
                if (((Boolean) zzbjo.zzc.zze()).booleanValue()) {
                    zzfpm zzfpmVarZzk2 = zzfesVar.zzk();
                    zzfoz zzfozVar3 = this.zzc;
                    zzfozVar3.zzg(zzcwyVar.zzr().zzb);
                    zzfozVar3.zzi(zzcwyVar.zzn().zze());
                    zzfozVar3.zzd(true);
                    zzfpmVarZzk2.zzb(zzfozVar3.zzm());
                } else {
                    zzfpm zzfpmVarZzk3 = zzfesVar.zzk();
                    zzfoz zzfozVar4 = this.zzc;
                    zzfozVar4.zzg(zzcwyVar.zzr().zzb);
                    zzfozVar4.zzi(zzcwyVar.zzn().zze());
                    zzfozVar4.zzd(true);
                    zzfpmVarZzk3.zzb(zzfozVar4.zzm());
                }
            }
            throw th;
        }
    }
}
