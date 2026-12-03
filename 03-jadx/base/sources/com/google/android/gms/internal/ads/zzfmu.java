package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfmu {
    private final zzfmm zza;
    private final ListenableFuture zzb;
    private boolean zzc = false;
    private boolean zzd = false;

    public zzfmu(final zzfls zzflsVar, final zzfml zzfmlVar, final zzfmm zzfmmVar) {
        this.zza = zzfmmVar;
        this.zzb = zzhav.zzh(zzhav.zzj(zzfmlVar.zza(zzfmmVar), new zzhad() { // from class: com.google.android.gms.internal.ads.zzfmt
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) {
                return this.zza.zzc(zzfmlVar, zzflsVar, zzfmmVar, (zzfmb) obj);
            }
        }, zzfmmVar.zza()), Exception.class, new zzhad() { // from class: com.google.android.gms.internal.ads.zzfmr
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) {
                return this.zza.zzd(zzfmlVar, (Exception) obj);
            }
        }, zzfmmVar.zza());
    }

    public final synchronized void zza(zzhas zzhasVar) {
        zzfmm zzfmmVar = this.zza;
        zzhav.zzr(zzhav.zzj(this.zzb, zzfms.zza, zzfmmVar.zza()), zzhasVar, zzfmmVar.zza());
    }

    public final synchronized ListenableFuture zzb(zzfmm zzfmmVar) {
        if (!this.zzd && !this.zzc) {
            zzfmm zzfmmVar2 = this.zza;
            if (zzfmmVar2.zzb() != null && zzfmmVar.zzb() != null && zzfmmVar2.zzb().equals(zzfmmVar.zzb())) {
                this.zzc = true;
                return this.zzb;
            }
        }
        return null;
    }

    final /* synthetic */ ListenableFuture zzc(zzfml zzfmlVar, zzfls zzflsVar, zzfmm zzfmmVar, zzfmb zzfmbVar) {
        synchronized (this) {
            this.zzd = true;
            zzfmlVar.zzb(zzfmbVar);
            if (this.zzc) {
                return zzhav.zza(new zzfmk(zzfmbVar, zzfmmVar));
            }
            zzflsVar.zzb(zzfmmVar.zzb(), zzfmbVar);
            return zzhav.zza(null);
        }
    }

    final /* synthetic */ ListenableFuture zzd(zzfml zzfmlVar, Exception exc) {
        synchronized (this) {
            this.zzd = true;
            throw exc;
        }
    }
}
