package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzalk implements zzagj {
    private final long zza;
    private final zzall[] zzb;
    private final int zzc;

    public zzalk(long j, zzall[] zzallVarArr, int i) {
        this.zza = j;
        this.zzb = zzallVarArr;
        this.zzc = i;
    }

    @Override // com.google.android.gms.internal.ads.zzagj
    public final long zza() {
        return this.zza;
    }

    @Override // com.google.android.gms.internal.ads.zzagj
    public final boolean zzb() {
        return true;
    }

    /* JADX WARN: Code duplicated, block: B:25:0x0062 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:26:0x0064  */
    /* JADX WARN: Code duplicated, block: B:28:0x0070  */
    /* JADX WARN: Code duplicated, block: B:32:0x0081  */
    /* JADX WARN: Code duplicated, block: B:34:0x0087  */
    /* JADX WARN: Code duplicated, block: B:38:0x0075 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:39:0x0075 A[SYNTHETIC] */
    @Override // com.google.android.gms.internal.ads.zzagj
    public final zzagh zzc(long j) {
        long j2;
        long j3;
        long j4;
        long j5;
        int i;
        long jZzh;
        long jZzh2;
        zzalv zzalvVar;
        int iZzb;
        zzall[] zzallVarArr = this.zzb;
        if (zzallVarArr.length == 0) {
            zzagk zzagkVar = zzagk.zza;
            return new zzagh(zzagkVar, zzagkVar);
        }
        int i2 = this.zzc;
        if (i2 != -1) {
            zzalv zzalvVar2 = zzallVarArr[i2].zzb;
            int iZzl = zzalm.zzl(zzalvVar2, j);
            if (iZzl == -1) {
                zzagk zzagkVar2 = zzagk.zza;
                return new zzagh(zzagkVar2, zzagkVar2);
            }
            long[] jArr = zzalvVar2.zzf;
            j3 = jArr[iZzl];
            long[] jArr2 = zzalvVar2.zzc;
            j2 = jArr2[iZzl];
            if (j3 < j && iZzl < zzalvVar2.zzb - 1 && (iZzb = zzalvVar2.zzb(j)) != -1 && iZzb != iZzl) {
                j4 = jArr[iZzb];
                j5 = jArr2[iZzb];
            }
            jZzh = j2;
            jZzh2 = j5;
            for (i = 0; i < zzallVarArr.length; i++) {
                if (i != i2) {
                    zzalvVar = zzallVarArr[i].zzb;
                    jZzh = zzalm.zzh(zzalvVar, j3, jZzh);
                    if (j4 != -9223372036854775807L) {
                        jZzh2 = zzalm.zzh(zzalvVar, j4, jZzh2);
                    }
                }
            }
            zzagk zzagkVar3 = new zzagk(j3, jZzh);
            return j4 == -9223372036854775807L ? new zzagh(zzagkVar3, zzagkVar3) : new zzagh(zzagkVar3, new zzagk(j4, jZzh2));
        }
        j2 = Long.MAX_VALUE;
        j3 = j;
        j4 = -9223372036854775807L;
        j5 = -1;
        jZzh = j2;
        jZzh2 = j5;
        while (i < zzallVarArr.length) {
            if (i != i2) {
                zzalvVar = zzallVarArr[i].zzb;
                jZzh = zzalm.zzh(zzalvVar, j3, jZzh);
                if (j4 != -9223372036854775807L) {
                    jZzh2 = zzalm.zzh(zzalvVar, j4, jZzh2);
                }
            }
        }
        zzagk zzagkVar4 = new zzagk(j3, jZzh);
        if (j4 == -9223372036854775807L) {
        }
    }
}
