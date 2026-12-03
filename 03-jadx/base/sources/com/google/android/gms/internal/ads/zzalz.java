package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzalz implements zzamf {
    private final zzafs zza;
    private final zzafr zzb;
    private long zzc = -1;
    private long zzd = -1;

    public zzalz(zzafs zzafsVar, zzafr zzafrVar) {
        this.zza = zzafsVar;
        this.zzb = zzafrVar;
    }

    @Override // com.google.android.gms.internal.ads.zzamf
    public final long zza(zzafg zzafgVar) {
        long j = this.zzd;
        if (j < 0) {
            return -1L;
        }
        this.zzd = -1L;
        return -(j + 2);
    }

    @Override // com.google.android.gms.internal.ads.zzamf
    public final void zzb(long j) {
        long[] jArr = this.zzb.zza;
        this.zzd = jArr[zzfk.zzm(jArr, j, true, true)];
    }

    @Override // com.google.android.gms.internal.ads.zzamf
    public final zzagj zzc() {
        zzgsj.zzi(this.zzc != -1);
        return new zzafq(this.zza, this.zzc);
    }

    public final void zzd(long j) {
        this.zzc = j;
    }
}
