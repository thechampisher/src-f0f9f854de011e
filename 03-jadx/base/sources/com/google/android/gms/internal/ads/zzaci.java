package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzaci implements zzaea {
    final /* synthetic */ zzus zza;
    final /* synthetic */ int zzb;
    final /* synthetic */ long zzc;
    final /* synthetic */ zzacm zzd;

    zzaci(zzacm zzacmVar, zzus zzusVar, int i, long j) {
        this.zza = zzusVar;
        this.zzb = i;
        this.zzc = j;
        Objects.requireNonNull(zzacmVar);
        this.zzd = zzacmVar;
    }

    @Override // com.google.android.gms.internal.ads.zzaea
    public final void zza(long j) {
        this.zzd.zzaB(this.zza, this.zzb, this.zzc, j);
    }

    @Override // com.google.android.gms.internal.ads.zzaea
    public final void zzb() {
        this.zzd.zzay(this.zza, this.zzb, this.zzc);
    }
}
