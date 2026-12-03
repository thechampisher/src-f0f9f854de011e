package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzakf implements zzake {
    private final long[] zza;
    private final long[] zzb;
    private final long zzc;
    private final long zzd;
    private final int zze;

    private zzakf(long[] jArr, long[] jArr2, long j, long j2, long j3, int i) {
        this.zza = jArr;
        this.zzb = jArr2;
        this.zzc = j;
        this.zzd = j3;
        this.zze = i;
    }

    public static zzakf zzd(long j, long j2, zzagc zzagcVar, zzes zzesVar) {
        int iZzs;
        zzes zzesVar2 = zzesVar;
        zzesVar2.zzk(6);
        int iZzB = zzesVar2.zzB();
        long j3 = zzagcVar.zzc;
        long j4 = iZzB;
        int iZzB2 = zzesVar2.zzB();
        if (iZzB2 <= 0) {
            return null;
        }
        long jZzr = zzfk.zzr((((long) iZzB2) * ((long) zzagcVar.zzg)) - 1, zzagcVar.zzd);
        int iZzt = zzesVar2.zzt();
        int iZzt2 = zzesVar2.zzt();
        int iZzt3 = zzesVar2.zzt();
        zzesVar2.zzk(2);
        long[] jArr = new long[iZzt];
        long[] jArr2 = new long[iZzt];
        int i = 0;
        long j5 = j2 + ((long) zzagcVar.zzc);
        while (i < iZzt) {
            long j6 = j3;
            jArr[i] = (((long) i) * jZzr) / ((long) iZzt);
            jArr2[i] = j5;
            if (iZzt3 == 1) {
                iZzs = zzesVar2.zzs();
            } else if (iZzt3 == 2) {
                iZzs = zzesVar2.zzt();
            } else if (iZzt3 == 3) {
                iZzs = zzesVar2.zzx();
            } else {
                if (iZzt3 != 4) {
                    return null;
                }
                iZzs = zzesVar2.zzH();
            }
            j5 += ((long) iZzs) * ((long) iZzt2);
            i++;
            zzesVar2 = zzesVar;
            iZzt = iZzt;
            j3 = j6;
        }
        long j7 = j2 + j3;
        long jMax = j7 + j4;
        if (j != -1 && j != jMax) {
            StringBuilder sb = new StringBuilder(String.valueOf(j).length() + 27 + String.valueOf(jMax).length());
            sb.append("VBRI data size mismatch: ");
            sb.append(j);
            sb.append(", ");
            sb.append(jMax);
            zzef.zzc("VbriSeeker", sb.toString());
        }
        if (jMax != j5) {
            StringBuilder sb2 = new StringBuilder(String.valueOf(jMax).length() + 43 + String.valueOf(j5).length() + 28);
            sb2.append("VBRI bytes and ToC mismatch (using max): ");
            sb2.append(jMax);
            sb2.append(", ");
            sb2.append(j5);
            sb2.append("\nSeeking will be inaccurate.");
            zzef.zzc("VbriSeeker", sb2.toString());
            jMax = Math.max(jMax, j5);
        }
        return new zzakf(jArr, jArr2, jZzr, j7, jMax, zzagcVar.zzf);
    }

    @Override // com.google.android.gms.internal.ads.zzagj
    public final long zza() {
        return this.zzc;
    }

    @Override // com.google.android.gms.internal.ads.zzagj
    public final boolean zzb() {
        return true;
    }

    @Override // com.google.android.gms.internal.ads.zzagj
    public final zzagh zzc(long j) {
        long[] jArr = this.zza;
        int iZzm = zzfk.zzm(jArr, j, true, true);
        long j2 = jArr[iZzm];
        long[] jArr2 = this.zzb;
        zzagk zzagkVar = new zzagk(j2, jArr2[iZzm]);
        if (zzagkVar.zzb >= j || iZzm == jArr.length - 1) {
            return new zzagh(zzagkVar, zzagkVar);
        }
        int i = iZzm + 1;
        return new zzagh(zzagkVar, new zzagk(jArr[i], jArr2[i]));
    }

    @Override // com.google.android.gms.internal.ads.zzake
    public final long zze(long j) {
        return this.zza[zzfk.zzm(this.zzb, j, true, true)];
    }

    @Override // com.google.android.gms.internal.ads.zzake
    public final long zzf() {
        return this.zzd;
    }

    @Override // com.google.android.gms.internal.ads.zzake
    public final int zzg() {
        return this.zze;
    }
}
