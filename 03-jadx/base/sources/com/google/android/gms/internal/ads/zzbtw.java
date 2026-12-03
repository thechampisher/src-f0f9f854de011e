package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzbtw {
    private final zzbsz zza;
    private ListenableFuture zzb;

    zzbtw(zzbsz zzbszVar) {
        this.zza = zzbszVar;
    }

    private final void zzd() {
        if (this.zzb == null) {
            final zzcfb zzcfbVar = new zzcfb();
            this.zzb = zzcfbVar;
            this.zza.zzb(null).zze(new zzcff() { // from class: com.google.android.gms.internal.ads.zzbtv
                @Override // com.google.android.gms.internal.ads.zzcff
                public final /* synthetic */ void zza(Object obj) {
                    zzcfbVar.zzc((zzbta) obj);
                }
            }, new zzcfd() { // from class: com.google.android.gms.internal.ads.zzbts
                @Override // com.google.android.gms.internal.ads.zzcfd
                public final /* synthetic */ void zza() {
                    zzcfbVar.zzd(new zzbtc("Cannot get Javascript Engine"));
                }
            });
        }
    }

    public final zzbtz zza(String str, zzbtg zzbtgVar, zzbtf zzbtfVar) {
        zzd();
        return new zzbtz(this.zzb, "google.afma.activeView.handleUpdate", zzbtgVar, zzbtfVar);
    }

    public final void zzb(final String str, final zzbov zzbovVar) {
        zzd();
        this.zzb = zzhav.zzj(this.zzb, new zzhad() { // from class: com.google.android.gms.internal.ads.zzbtt
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) {
                zzbta zzbtaVar = (zzbta) obj;
                zzbtaVar.zzm(str, zzbovVar);
                return zzhav.zza(zzbtaVar);
            }
        }, zzcew.zzh);
    }

    public final void zzc(final String str, final zzbov zzbovVar) {
        this.zzb = zzhav.zzk(this.zzb, new zzgsa() { // from class: com.google.android.gms.internal.ads.zzbtu
            @Override // com.google.android.gms.internal.ads.zzgsa
            public final /* synthetic */ Object apply(Object obj) {
                zzbta zzbtaVar = (zzbta) obj;
                zzbtaVar.zzn(str, zzbovVar);
                return zzbtaVar;
            }
        }, zzcew.zzh);
    }
}
