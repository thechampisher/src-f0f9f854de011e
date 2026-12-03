package com.google.android.gms.internal.ads;

import android.os.ParcelFileDescriptor;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzeff extends zzbzy {
    final /* synthetic */ zzefh zza;

    protected zzeff(zzefh zzefhVar) {
        Objects.requireNonNull(zzefhVar);
        this.zza = zzefhVar;
    }

    @Override // com.google.android.gms.internal.ads.zzbzz
    public final void zze(ParcelFileDescriptor parcelFileDescriptor) {
        ParcelFileDescriptor.AutoCloseInputStream autoCloseInputStream = new ParcelFileDescriptor.AutoCloseInputStream(parcelFileDescriptor);
        zzefh zzefhVar = this.zza;
        zzefhVar.zza.zzc(new zzefx(autoCloseInputStream, zzefhVar.zze));
    }

    @Override // com.google.android.gms.internal.ads.zzbzz
    public final void zzf(com.google.android.gms.ads.internal.util.zzba zzbaVar) {
        this.zza.zza.zzd(zzbaVar.zzb());
    }

    @Override // com.google.android.gms.internal.ads.zzbzz
    public final void zzg(ParcelFileDescriptor parcelFileDescriptor, zzcai zzcaiVar) {
        this.zza.zza.zzc(new zzefx(new ParcelFileDescriptor.AutoCloseInputStream(parcelFileDescriptor), zzcaiVar));
    }
}
