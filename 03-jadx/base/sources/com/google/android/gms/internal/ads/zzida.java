package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzida implements zzicr {
    final int zza;
    final zzigg zzb;
    final boolean zzc;
    final boolean zzd;

    zzida(zzidi zzidiVar, int i, zzigg zziggVar, boolean z, boolean z2) {
        this.zza = i;
        this.zzb = zziggVar;
        this.zzc = z;
        this.zzd = z2;
    }

    @Override // java.lang.Comparable
    public final /* synthetic */ int compareTo(Object obj) {
        return this.zza - ((zzida) obj).zza;
    }

    @Override // com.google.android.gms.internal.ads.zzicr
    public final int zza() {
        return this.zza;
    }

    @Override // com.google.android.gms.internal.ads.zzicr
    public final zzigg zzb() {
        return this.zzb;
    }

    @Override // com.google.android.gms.internal.ads.zzicr
    public final zzigh zzc() {
        return this.zzb.zza();
    }

    @Override // com.google.android.gms.internal.ads.zzicr
    public final boolean zzd() {
        return this.zzc;
    }

    @Override // com.google.android.gms.internal.ads.zzicr
    public final boolean zze() {
        return this.zzd;
    }
}
