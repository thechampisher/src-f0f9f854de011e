package com.google.android.gms.internal.ads;

import android.os.ParcelFileDescriptor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzefg extends zzbzy {
    private final zzcfb zza;
    private final zzcai zzb;

    zzefg(zzcfb zzcfbVar, zzcai zzcaiVar) {
        this.zza = zzcfbVar;
        this.zzb = zzcaiVar;
    }

    @Override // com.google.android.gms.internal.ads.zzbzz
    public final void zze(ParcelFileDescriptor parcelFileDescriptor) {
        this.zza.zzc(new zzefx(new ParcelFileDescriptor.AutoCloseInputStream(parcelFileDescriptor), this.zzb));
    }

    @Override // com.google.android.gms.internal.ads.zzbzz
    public final void zzf(com.google.android.gms.ads.internal.util.zzba zzbaVar) {
        this.zza.zzd(zzbaVar.zzb());
    }

    @Override // com.google.android.gms.internal.ads.zzbzz
    public final void zzg(ParcelFileDescriptor parcelFileDescriptor, zzcai zzcaiVar) {
        this.zza.zzc(new zzefx(new ParcelFileDescriptor.AutoCloseInputStream(parcelFileDescriptor), zzcaiVar));
    }
}
