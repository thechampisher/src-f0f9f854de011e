package com.google.android.gms.internal.ads;

import android.content.Context;
import com.google.android.gms.ads.internal.overlay.AdOverlayInfoParcel;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzemi implements zzdmt {
    final /* synthetic */ zzcfb zza;
    final /* synthetic */ zzfjk zzb;
    final /* synthetic */ zzemk zzc;

    zzemi(zzemk zzemkVar, zzcfb zzcfbVar, zzfjk zzfjkVar) {
        this.zza = zzcfbVar;
        this.zzb = zzfjkVar;
        Objects.requireNonNull(zzemkVar);
        this.zzc = zzemkVar;
    }

    @Override // com.google.android.gms.internal.ads.zzdmt
    public final void zza(boolean z, Context context, zzdcj zzdcjVar) {
        try {
            com.google.android.gms.ads.internal.zzt.zzb();
            com.google.android.gms.ads.internal.overlay.zzn.zza(context, (AdOverlayInfoParcel) this.zza.get(), true, this.zzc.zzd());
        } catch (Exception unused) {
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdmt
    public final zzfjk zzb() {
        return this.zzb;
    }
}
