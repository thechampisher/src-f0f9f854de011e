package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzfft implements zzhas {
    final /* synthetic */ zzfpj zza;
    final /* synthetic */ zzfoz zzb;
    final /* synthetic */ zzcvv zzc;
    final /* synthetic */ zzffx zzd;

    zzfft(zzffx zzffxVar, zzfpj zzfpjVar, zzfoz zzfozVar, zzcvv zzcvvVar) {
        this.zza = zzfpjVar;
        this.zzb = zzfozVar;
        this.zzc = zzcvvVar;
        Objects.requireNonNull(zzffxVar);
        this.zzd = zzffxVar;
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final void zza(Throwable th) {
        zzfpj zzfpjVar;
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgL)).booleanValue()) {
            com.google.android.gms.ads.internal.util.zze.zzb("Banner ad failed to load", th);
        }
        zzffx zzffxVar = this.zzd;
        synchronized (zzffxVar) {
            zzcvv zzcvvVar = this.zzc;
            com.google.android.gms.ads.internal.client.zze zzeVarZzg = zzcvvVar.zzc().zzg(th);
            zzffxVar.zzs(zzeVarZzg);
            zzcvvVar.zzb().zzdJ(zzeVarZzg);
            zzfla.zza(zzeVarZzg.zza, th, "BannerAdLoader.onFailure");
            if (zzffxVar.zzr()) {
                zzffxVar.zzn();
                zzffxVar.zzo().zzd(zzffxVar.zzq().zzc());
            }
            if (!((Boolean) zzbjo.zzc.zze()).booleanValue() || (zzfpjVar = this.zza) == null) {
                zzfpm zzfpmVarZzp = zzffxVar.zzp();
                zzfoz zzfozVar = this.zzb;
                zzfozVar.zzh(zzeVarZzg);
                zzfozVar.zzj(th);
                zzfozVar.zzd(false);
                zzfpmVarZzp.zzb(zzfozVar.zzm());
            } else {
                zzfpjVar.zzf(zzeVarZzg);
                zzfoz zzfozVar2 = this.zzb;
                zzfozVar2.zzj(th);
                zzfozVar2.zzd(false);
                zzfpjVar.zza(zzfozVar2);
                zzfpjVar.zzh();
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:14:0x0046 A[Catch: all -> 0x006c, TryCatch #0 {, blocks: (B:5:0x0007, B:6:0x000a, B:8:0x0010, B:9:0x0013, B:11:0x0022, B:13:0x0026, B:15:0x006a, B:14:0x0046), top: B:20:0x0007 }] */
    /* JADX WARN: Code duplicated, block: B:8:0x0010 A[Catch: all -> 0x006c, TryCatch #0 {, blocks: (B:5:0x0007, B:6:0x000a, B:8:0x0010, B:9:0x0013, B:11:0x0022, B:13:0x0026, B:15:0x006a, B:14:0x0046), top: B:20:0x0007 }] */
    @Override // com.google.android.gms.internal.ads.zzhas
    public final /* bridge */ /* synthetic */ void zzb(Object obj) {
        zzfpj zzfpjVar;
        zzffx zzffxVar = this.zzd;
        zzcuq zzcuqVar = (zzcuq) obj;
        synchronized (zzffxVar) {
            if (zzcuqVar != null) {
                zzcuqVar.zzt();
                if (zzffxVar.zzr()) {
                    zzffxVar.zzc();
                }
                if (((Boolean) zzbjo.zzc.zze()).booleanValue() || (zzfpjVar = this.zza) == null) {
                    zzfpm zzfpmVarZzp = zzffxVar.zzp();
                    zzfoz zzfozVar = this.zzb;
                    zzfozVar.zzg(zzcuqVar.zzr().zzb);
                    zzfozVar.zzi(zzcuqVar.zzn().zze());
                    zzfozVar.zzd(true);
                    zzfpmVarZzp.zzb(zzfozVar.zzm());
                } else {
                    zzfpjVar.zze(zzcuqVar.zzr().zzb);
                    zzfpjVar.zzg(zzcuqVar.zzn().zze());
                    zzfoz zzfozVar2 = this.zzb;
                    zzfozVar2.zzd(true);
                    zzfpjVar.zza(zzfozVar2);
                    zzfpjVar.zzh();
                }
            } else {
                if (zzffxVar.zzr()) {
                    zzffxVar.zzc();
                }
                if (((Boolean) zzbjo.zzc.zze()).booleanValue()) {
                    zzfpm zzfpmVarZzp2 = zzffxVar.zzp();
                    zzfoz zzfozVar3 = this.zzb;
                    zzfozVar3.zzg(zzcuqVar.zzr().zzb);
                    zzfozVar3.zzi(zzcuqVar.zzn().zze());
                    zzfozVar3.zzd(true);
                    zzfpmVarZzp2.zzb(zzfozVar3.zzm());
                } else {
                    zzfpm zzfpmVarZzp3 = zzffxVar.zzp();
                    zzfoz zzfozVar4 = this.zzb;
                    zzfozVar4.zzg(zzcuqVar.zzr().zzb);
                    zzfozVar4.zzi(zzcuqVar.zzn().zze());
                    zzfozVar4.zzd(true);
                    zzfpmVarZzp3.zzb(zzfozVar4.zzm());
                }
            }
            throw th;
        }
    }
}
