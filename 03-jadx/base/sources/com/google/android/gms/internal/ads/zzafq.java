package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzafq implements zzagj {
    private final zzafs zza;
    private final long zzb;

    public zzafq(zzafs zzafsVar, long j) {
        this.zza = zzafsVar;
        this.zzb = j;
    }

    private final zzagk zzd(long j, long j2) {
        return new zzagk((j * 1000000) / ((long) this.zza.zze), this.zzb + j2);
    }

    @Override // com.google.android.gms.internal.ads.zzagj
    public final long zza() {
        return this.zza.zza();
    }

    @Override // com.google.android.gms.internal.ads.zzagj
    public final boolean zzb() {
        return true;
    }

    @Override // com.google.android.gms.internal.ads.zzagj
    public final zzagh zzc(long j) {
        zzafs zzafsVar = this.zza;
        zzafr zzafrVar = zzafsVar.zzk;
        zzafrVar.getClass();
        long jZzb = zzafsVar.zzb(j);
        long[] jArr = zzafrVar.zza;
        int iZzm = zzfk.zzm(jArr, jZzb, true, false);
        long j2 = iZzm == -1 ? 0L : jArr[iZzm];
        long[] jArr2 = zzafrVar.zzb;
        zzagk zzagkVarZzd = zzd(j2, iZzm != -1 ? jArr2[iZzm] : 0L);
        if (zzagkVarZzd.zzb == j || iZzm == jArr.length - 1) {
            return new zzagh(zzagkVarZzd, zzagkVarZzd);
        }
        int i = iZzm + 1;
        return new zzagh(zzagkVarZzd, zzd(jArr[i], jArr2[i]));
    }
}
