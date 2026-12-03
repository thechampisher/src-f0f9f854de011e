package com.google.android.gms.internal.ads;

import com.google.android.gms.dynamic.IObjectWrapper;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzepp extends zzcbe {
    final /* synthetic */ zzdeh zza;
    final /* synthetic */ zzdbu zzb;
    final /* synthetic */ zzddd zzc;
    final /* synthetic */ zzdkm zzd;

    zzepp(zzepq zzepqVar, zzdeh zzdehVar, zzdbu zzdbuVar, zzddd zzdddVar, zzdkm zzdkmVar) {
        this.zza = zzdehVar;
        this.zzb = zzdbuVar;
        this.zzc = zzdddVar;
        this.zzd = zzdkmVar;
        Objects.requireNonNull(zzepqVar);
    }

    @Override // com.google.android.gms.internal.ads.zzcbf
    public final void zze(IObjectWrapper iObjectWrapper) {
    }

    @Override // com.google.android.gms.internal.ads.zzcbf
    public final void zzf(IObjectWrapper iObjectWrapper, int i) {
    }

    @Override // com.google.android.gms.internal.ads.zzcbf
    public final void zzg(IObjectWrapper iObjectWrapper) {
    }

    @Override // com.google.android.gms.internal.ads.zzcbf
    public final void zzh(IObjectWrapper iObjectWrapper) {
        this.zza.zzh();
    }

    @Override // com.google.android.gms.internal.ads.zzcbf
    public final void zzi(IObjectWrapper iObjectWrapper) {
        this.zzd.zza();
    }

    @Override // com.google.android.gms.internal.ads.zzcbf
    public final void zzj(IObjectWrapper iObjectWrapper) {
        this.zza.zzdU(4);
    }

    @Override // com.google.android.gms.internal.ads.zzcbf
    public final void zzk(IObjectWrapper iObjectWrapper, zzcbg zzcbgVar) {
        this.zzd.zzb(zzcbgVar);
    }

    @Override // com.google.android.gms.internal.ads.zzcbf
    public final void zzl(IObjectWrapper iObjectWrapper) {
        this.zzb.onAdClicked();
    }

    @Override // com.google.android.gms.internal.ads.zzcbf
    public final void zzm(IObjectWrapper iObjectWrapper, int i) {
    }

    @Override // com.google.android.gms.internal.ads.zzcbf
    public final void zzn(IObjectWrapper iObjectWrapper) {
        this.zzc.zzb();
    }

    @Override // com.google.android.gms.internal.ads.zzcbf
    public final void zzo(IObjectWrapper iObjectWrapper) {
        this.zzc.zzf();
    }

    @Override // com.google.android.gms.internal.ads.zzcbf
    public final void zzp(IObjectWrapper iObjectWrapper) {
        this.zzd.zzb(null);
    }
}
