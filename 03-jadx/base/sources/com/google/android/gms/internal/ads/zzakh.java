package com.google.android.gms.internal.ads;

import com.google.firebase.remoteconfig.FirebaseRemoteConfig;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzakh implements zzake {
    private final long zza;
    private final int zzb;
    private final long zzc;
    private final int zzd;
    private final long zze;
    private final long zzf;
    private final long[] zzg;

    private zzakh(long j, int i, long j2, int i2, long j3, long[] jArr) {
        this.zza = j;
        this.zzb = i;
        this.zzc = j2;
        this.zzd = i2;
        this.zze = j3;
        this.zzg = jArr;
        this.zzf = j3 != -1 ? j + j3 : -1L;
    }

    public static zzakh zzd(zzakg zzakgVar, long j) {
        long jZzb = zzakgVar.zzb();
        if (jZzb == -9223372036854775807L) {
            return null;
        }
        zzagc zzagcVar = zzakgVar.zza;
        return new zzakh(j, zzagcVar.zzc, jZzb, zzagcVar.zzf, zzakgVar.zzc, zzakgVar.zzg);
    }

    private final long zzh(int i) {
        return (this.zzc * ((long) i)) / 100;
    }

    @Override // com.google.android.gms.internal.ads.zzagj
    public final long zza() {
        return this.zzc;
    }

    @Override // com.google.android.gms.internal.ads.zzagj
    public final boolean zzb() {
        return this.zzg != null;
    }

    @Override // com.google.android.gms.internal.ads.zzagj
    public final zzagh zzc(long j) {
        if (!zzb()) {
            zzagk zzagkVar = new zzagk(0L, this.zza + ((long) this.zzb));
            return new zzagh(zzagkVar, zzagkVar);
        }
        long j2 = this.zzc;
        String str = zzfk.zza;
        long jMax = Math.max(0L, Math.min(j, j2));
        double d = (jMax * 100.0d) / j2;
        double d2 = FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE;
        if (d > FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE) {
            if (d >= 100.0d) {
                d2 = 256.0d;
            } else {
                int i = (int) d;
                long[] jArr = this.zzg;
                jArr.getClass();
                long[] jArr2 = jArr;
                double d3 = jArr2[i];
                d2 = d3 + ((d - ((double) i)) * ((i == 99 ? 256.0d : jArr2[i + 1]) - d3));
            }
        }
        long j3 = this.zze;
        zzagk zzagkVar2 = new zzagk(jMax, this.zza + Math.max(this.zzb, Math.min(Math.round((d2 / 256.0d) * j3), j3 - 1)));
        return new zzagh(zzagkVar2, zzagkVar2);
    }

    @Override // com.google.android.gms.internal.ads.zzake
    public final long zze(long j) {
        if (!zzb()) {
            return 0L;
        }
        long j2 = j - this.zza;
        if (j2 <= this.zzb) {
            return 0L;
        }
        long[] jArr = this.zzg;
        jArr.getClass();
        long[] jArr2 = jArr;
        double d = (j2 * 256.0d) / this.zze;
        int iZzm = zzfk.zzm(jArr2, (long) d, true, true);
        long jZzh = zzh(iZzm);
        long j3 = jArr2[iZzm];
        int i = iZzm + 1;
        long jZzh2 = zzh(i);
        long j4 = iZzm == 99 ? 256L : jArr2[i];
        return jZzh + Math.round((j3 == j4 ? FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE : (d - j3) / (j4 - j3)) * (jZzh2 - jZzh));
    }

    @Override // com.google.android.gms.internal.ads.zzake
    public final long zzf() {
        return this.zzf;
    }

    @Override // com.google.android.gms.internal.ads.zzake
    public final int zzg() {
        return this.zzd;
    }
}
