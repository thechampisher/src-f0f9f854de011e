package com.google.android.gms.internal.ads;

import java.util.Objects;
import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzfit implements zzhas {
    final /* synthetic */ zzesw zza;
    final /* synthetic */ zzfpj zzb;
    final /* synthetic */ zzfoz zzc;
    final /* synthetic */ zzfiw zzd;
    final /* synthetic */ zzfix zze;

    zzfit(zzfix zzfixVar, zzesw zzeswVar, zzfpj zzfpjVar, zzfoz zzfozVar, zzfiw zzfiwVar) {
        this.zza = zzeswVar;
        this.zzb = zzfpjVar;
        this.zzc = zzfozVar;
        this.zzd = zzfiwVar;
        Objects.requireNonNull(zzfixVar);
        this.zze = zzfixVar;
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final void zza(Throwable th) {
        zzfpj zzfpjVar;
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgL)).booleanValue()) {
            com.google.android.gms.ads.internal.util.zze.zzb("Rewarded ad failed to load", th);
        }
        zzfix zzfixVar = this.zze;
        zzduw zzduwVar = (zzduw) zzfixVar.zzh().zzd();
        final com.google.android.gms.ads.internal.client.zze zzeVarZzb = zzduwVar == null ? zzflf.zzb(th, null) : zzduwVar.zza().zzg(th);
        synchronized (zzfixVar) {
            try {
                if (zzduwVar != null) {
                    zzduwVar.zze().zzdJ(zzeVarZzb);
                    zzfixVar.zzf().execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzfis
                        @Override // java.lang.Runnable
                        public final /* synthetic */ void run() {
                            this.zza.zze.zzg().zzdJ(zzeVarZzb);
                        }
                    });
                } else {
                    zzfixVar.zzg().zzdJ(zzeVarZzb);
                    zzfixVar.zze(this.zzd).zzh().zza().zzd().zzo();
                }
                zzfla.zza(zzeVarZzb.zza, th, "RewardedAdLoader.onFailure");
                this.zza.zza();
                if (!((Boolean) zzbjo.zzc.zze()).booleanValue() || (zzfpjVar = this.zzb) == null) {
                    zzfpm zzfpmVarZzi = zzfixVar.zzi();
                    zzfoz zzfozVar = this.zzc;
                    zzfozVar.zzh(zzeVarZzb);
                    zzfozVar.zzj(th);
                    zzfozVar.zzd(false);
                    zzfpmVarZzi.zzb(zzfozVar.zzm());
                } else {
                    zzfpjVar.zzf(zzeVarZzb);
                    zzfoz zzfozVar2 = this.zzc;
                    zzfozVar2.zzj(th);
                    zzfozVar2.zzd(false);
                    zzfpjVar.zza(zzfozVar2);
                    zzfpjVar.zzh();
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:11:0x0067 A[Catch: all -> 0x008d, TryCatch #0 {, blocks: (B:5:0x0007, B:6:0x000a, B:8:0x0043, B:10:0x0047, B:12:0x008b, B:11:0x0067), top: B:17:0x0007 }] */
    @Override // com.google.android.gms.internal.ads.zzhas
    public final /* bridge */ /* synthetic */ void zzb(Object obj) {
        zzfpj zzfpjVar;
        zzfix zzfixVar = this.zze;
        zzdur zzdurVar = (zzdur) obj;
        synchronized (zzfixVar) {
            if (zzdurVar != null) {
                zzdurVar.zzt();
                zzdurVar.zzq().zzd(zzfixVar.zzg());
                this.zza.zzb(zzdurVar);
                Executor executorZzf = zzfixVar.zzf();
                final zzfio zzfioVarZzg = zzfixVar.zzg();
                Objects.requireNonNull(zzfioVarZzg);
                executorZzf.execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzfir
                    @Override // java.lang.Runnable
                    public final /* synthetic */ void run() {
                        zzfioVarZzg.zzg();
                    }
                });
                zzfixVar.zzg().onAdMetadataChanged();
                if (((Boolean) zzbjo.zzc.zze()).booleanValue() || (zzfpjVar = this.zzb) == null) {
                    zzfpm zzfpmVarZzi = zzfixVar.zzi();
                    zzfoz zzfozVar = this.zzc;
                    zzfozVar.zzg(zzdurVar.zzr().zzb);
                    zzfozVar.zzi(zzdurVar.zzn().zze());
                    zzfozVar.zzd(true);
                    zzfpmVarZzi.zzb(zzfozVar.zzm());
                } else {
                    zzfpjVar.zze(zzdurVar.zzr().zzb);
                    zzfpjVar.zzg(zzdurVar.zzn().zze());
                    zzfoz zzfozVar2 = this.zzc;
                    zzfozVar2.zzd(true);
                    zzfpjVar.zza(zzfozVar2);
                    zzfpjVar.zzh();
                }
            } else {
                zzdurVar.zzq().zzd(zzfixVar.zzg());
                this.zza.zzb(zzdurVar);
                Executor executorZzf2 = zzfixVar.zzf();
                final zzfio zzfioVarZzg2 = zzfixVar.zzg();
                Objects.requireNonNull(zzfioVarZzg2);
                executorZzf2.execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzfir
                    @Override // java.lang.Runnable
                    public final /* synthetic */ void run() {
                        zzfioVarZzg2.zzg();
                    }
                });
                zzfixVar.zzg().onAdMetadataChanged();
                if (((Boolean) zzbjo.zzc.zze()).booleanValue()) {
                    zzfpm zzfpmVarZzi2 = zzfixVar.zzi();
                    zzfoz zzfozVar3 = this.zzc;
                    zzfozVar3.zzg(zzdurVar.zzr().zzb);
                    zzfozVar3.zzi(zzdurVar.zzn().zze());
                    zzfozVar3.zzd(true);
                    zzfpmVarZzi2.zzb(zzfozVar3.zzm());
                } else {
                    zzfpm zzfpmVarZzi3 = zzfixVar.zzi();
                    zzfoz zzfozVar4 = this.zzc;
                    zzfozVar4.zzg(zzdurVar.zzr().zzb);
                    zzfozVar4.zzi(zzdurVar.zzn().zze());
                    zzfozVar4.zzd(true);
                    zzfpmVarZzi3.zzb(zzfozVar4.zzm());
                }
            }
            throw th;
        }
    }
}
