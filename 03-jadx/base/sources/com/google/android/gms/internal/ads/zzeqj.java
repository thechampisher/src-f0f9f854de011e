package com.google.android.gms.internal.ads;

import android.view.View;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzeqj implements com.google.android.gms.ads.internal.zzg {
    final /* synthetic */ zzcfb zza;
    final /* synthetic */ zzfjv zzb;
    final /* synthetic */ zzfjk zzc;
    final /* synthetic */ zzeqq zzd;
    final /* synthetic */ zzeql zze;

    zzeqj(zzeql zzeqlVar, zzcfb zzcfbVar, zzfjv zzfjvVar, zzfjk zzfjkVar, zzeqq zzeqqVar) {
        this.zza = zzcfbVar;
        this.zzb = zzfjvVar;
        this.zzc = zzfjkVar;
        this.zzd = zzeqqVar;
        Objects.requireNonNull(zzeqlVar);
        this.zze = zzeqlVar;
    }

    @Override // com.google.android.gms.ads.internal.zzg
    public final void zza(View view) {
        zzeqq zzeqqVar = this.zzd;
        this.zza.zzc(this.zze.zzd().zza(this.zzb, this.zzc, view, zzeqqVar));
    }

    @Override // com.google.android.gms.ads.internal.zzg
    public final void zzb() {
    }

    @Override // com.google.android.gms.ads.internal.zzg
    public final void zzc() {
    }
}
