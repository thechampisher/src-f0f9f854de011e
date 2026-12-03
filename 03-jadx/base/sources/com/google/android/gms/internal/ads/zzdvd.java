package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzdvd implements zzbxm {
    final /* synthetic */ zzdvm zza;

    zzdvd(zzdvm zzdvmVar) {
        Objects.requireNonNull(zzdvmVar);
        this.zza = zzdvmVar;
    }

    @Override // com.google.android.gms.internal.ads.zzbxm
    public final void zza(int i, int i2, int i3, int i4) {
        this.zza.zzg().zzc();
    }

    @Override // com.google.android.gms.internal.ads.zzbxm
    public final void zzb() {
        this.zza.zzg().zza();
    }

    @Override // com.google.android.gms.internal.ads.zzbxm
    public final void zzc() {
        this.zza.zzh().zza();
    }
}
