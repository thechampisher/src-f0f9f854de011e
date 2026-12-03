package com.google.android.gms.internal.ads;

import android.view.View;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzeqt implements com.google.android.gms.ads.internal.zzg {
    final /* synthetic */ zzdlf zza;

    zzeqt(zzequ zzequVar, zzdlf zzdlfVar) {
        this.zza = zzdlfVar;
        Objects.requireNonNull(zzequVar);
    }

    @Override // com.google.android.gms.ads.internal.zzg
    public final void zza(View view) {
    }

    @Override // com.google.android.gms.ads.internal.zzg
    public final void zzb() {
        this.zza.zzc().onAdClicked();
    }

    @Override // com.google.android.gms.ads.internal.zzg
    public final void zzc() {
        zzdlf zzdlfVar = this.zza;
        zzdlfVar.zzd().zza();
        zzdlfVar.zze().zza();
    }
}
