package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzajv extends zzaev implements zzake {
    private final long zza;
    private final int zzb;
    private final int zzc;
    private final long zzd;

    public zzajv(long j, long j2, int i, int i2, boolean z) {
        super(j, j2, i, i2, false);
        this.zza = j2;
        this.zzb = i;
        this.zzc = i2;
        this.zzd = j != -1 ? j : -1L;
    }

    @Override // com.google.android.gms.internal.ads.zzake
    public final long zze(long j) {
        return zzd(j);
    }

    @Override // com.google.android.gms.internal.ads.zzake
    public final long zzf() {
        return this.zzd;
    }

    @Override // com.google.android.gms.internal.ads.zzake
    public final int zzg() {
        return this.zzb;
    }

    public final zzajv zzh(long j) {
        return new zzajv(j, this.zza, this.zzb, this.zzc, false);
    }
}
