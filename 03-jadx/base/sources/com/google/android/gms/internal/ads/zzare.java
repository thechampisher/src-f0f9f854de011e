package com.google.android.gms.internal.ads;

import java.math.RoundingMode;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzare implements zzagj {
    private final zzarb zza;
    private final int zzb;
    private final long zzc;
    private final long zzd;
    private final long zze;

    public zzare(zzarb zzarbVar, int i, long j, long j2) {
        this.zza = zzarbVar;
        this.zzb = i;
        this.zzc = j;
        long j3 = (j2 - j) / ((long) zzarbVar.zzd);
        this.zzd = j3;
        this.zze = zzd(j3);
    }

    private final long zzd(long j) {
        return zzfk.zzt(j * ((long) this.zzb), 1000000L, this.zza.zzc, RoundingMode.DOWN);
    }

    @Override // com.google.android.gms.internal.ads.zzagj
    public final long zza() {
        return this.zze;
    }

    @Override // com.google.android.gms.internal.ads.zzagj
    public final boolean zzb() {
        return true;
    }

    @Override // com.google.android.gms.internal.ads.zzagj
    public final zzagh zzc(long j) {
        long j2 = this.zzb;
        zzarb zzarbVar = this.zza;
        long j3 = (((long) zzarbVar.zzc) * j) / (j2 * 1000000);
        String str = zzfk.zza;
        long j4 = this.zzd - 1;
        long jMax = Math.max(0L, Math.min(j3, j4));
        long j5 = zzarbVar.zzd;
        long jZzd = zzd(jMax);
        long j6 = this.zzc;
        zzagk zzagkVar = new zzagk(jZzd, (jMax * j5) + j6);
        if (jZzd >= j || jMax == j4) {
            return new zzagh(zzagkVar, zzagkVar);
        }
        long j7 = jMax + 1;
        return new zzagh(zzagkVar, new zzagk(zzd(j7), j6 + (j5 * j7)));
    }
}
