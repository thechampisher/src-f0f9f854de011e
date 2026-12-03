package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzetb implements zzhas {
    final /* synthetic */ zzesw zza;
    final /* synthetic */ zzfpj zzb;
    final /* synthetic */ zzfoz zzc;
    final /* synthetic */ zzdnh zzd;
    final /* synthetic */ zzete zze;

    zzetb(zzete zzeteVar, zzesw zzeswVar, zzfpj zzfpjVar, zzfoz zzfozVar, zzdnh zzdnhVar) {
        this.zza = zzeswVar;
        this.zzb = zzfpjVar;
        this.zzc = zzfozVar;
        this.zzd = zzdnhVar;
        Objects.requireNonNull(zzeteVar);
        this.zze = zzeteVar;
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final void zza(Throwable th) {
        zzfpj zzfpjVar;
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgL)).booleanValue()) {
            com.google.android.gms.ads.internal.util.zze.zzb("Native ad failed to load", th);
        }
        zzdnh zzdnhVar = this.zzd;
        final com.google.android.gms.ads.internal.client.zze zzeVarZzg = zzdnhVar.zza().zzg(th);
        zzdnhVar.zzb().zzdJ(zzeVarZzg);
        zzete zzeteVar = this.zze;
        zzeteVar.zze().zzb().execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzesz
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zze.zzf().zze().zzdJ(zzeVarZzg);
            }
        });
        zzfla.zza(zzeVarZzg.zza, th, "NativeAdLoader.onFailure");
        this.zza.zza();
        if (!((Boolean) zzbjo.zzc.zze()).booleanValue() || (zzfpjVar = this.zzb) == null) {
            zzfpm zzfpmVarZzg = zzeteVar.zzg();
            zzfoz zzfozVar = this.zzc;
            zzfozVar.zzh(zzeVarZzg);
            zzfozVar.zzj(th);
            zzfozVar.zzd(false);
            zzfpmVarZzg.zzb(zzfozVar.zzm());
            return;
        }
        zzfpjVar.zzf(zzeVarZzg);
        zzfoz zzfozVar2 = this.zzc;
        zzfozVar2.zzj(th);
        zzfozVar2.zzd(false);
        zzfpjVar.zza(zzfozVar2);
        zzfpjVar.zzh();
    }

    /* JADX WARN: Code duplicated, block: B:11:0x0061 A[Catch: all -> 0x0087, TryCatch #0 {, blocks: (B:5:0x0007, B:6:0x000a, B:8:0x003d, B:10:0x0041, B:12:0x0085, B:11:0x0061), top: B:17:0x0007 }] */
    @Override // com.google.android.gms.internal.ads.zzhas
    public final /* bridge */ /* synthetic */ void zzb(Object obj) {
        zzfpj zzfpjVar;
        zzete zzeteVar = this.zze;
        zzcwy zzcwyVar = (zzcwy) obj;
        synchronized (zzeteVar) {
            if (zzcwyVar != null) {
                zzcwyVar.zzt();
                zzcwyVar.zzq().zza(zzeteVar.zzf().zzc());
                this.zza.zzb(zzcwyVar);
                zzeteVar.zze().zzb().execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzeta
                    @Override // java.lang.Runnable
                    public final /* synthetic */ void run() {
                        this.zza.zze.zzf().zzd().zzg();
                    }
                });
                if (((Boolean) zzbjo.zzc.zze()).booleanValue() || (zzfpjVar = this.zzb) == null) {
                    zzfpm zzfpmVarZzg = zzeteVar.zzg();
                    zzfoz zzfozVar = this.zzc;
                    zzfozVar.zzg(zzcwyVar.zzr().zzb);
                    zzfozVar.zzi(zzcwyVar.zzn().zze());
                    zzfozVar.zzd(true);
                    zzfpmVarZzg.zzb(zzfozVar.zzm());
                } else {
                    zzfpjVar.zze(zzcwyVar.zzr().zzb);
                    zzfpjVar.zzg(zzcwyVar.zzn().zze());
                    zzfoz zzfozVar2 = this.zzc;
                    zzfozVar2.zzd(true);
                    zzfpjVar.zza(zzfozVar2);
                    zzfpjVar.zzh();
                }
            } else {
                zzcwyVar.zzq().zza(zzeteVar.zzf().zzc());
                this.zza.zzb(zzcwyVar);
                zzeteVar.zze().zzb().execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzeta
                    @Override // java.lang.Runnable
                    public final /* synthetic */ void run() {
                        this.zza.zze.zzf().zzd().zzg();
                    }
                });
                if (((Boolean) zzbjo.zzc.zze()).booleanValue()) {
                    zzfpm zzfpmVarZzg2 = zzeteVar.zzg();
                    zzfoz zzfozVar3 = this.zzc;
                    zzfozVar3.zzg(zzcwyVar.zzr().zzb);
                    zzfozVar3.zzi(zzcwyVar.zzn().zze());
                    zzfozVar3.zzd(true);
                    zzfpmVarZzg2.zzb(zzfozVar3.zzm());
                } else {
                    zzfpm zzfpmVarZzg3 = zzeteVar.zzg();
                    zzfoz zzfozVar4 = this.zzc;
                    zzfozVar4.zzg(zzcwyVar.zzr().zzb);
                    zzfozVar4.zzi(zzcwyVar.zzn().zze());
                    zzfozVar4.zzd(true);
                    zzfpmVarZzg3.zzb(zzfozVar4.zzm());
                }
            }
            throw th;
        }
    }
}
