package com.google.android.gms.internal.ads;

import android.util.Pair;
import androidx.media3.common.C;
import com.google.firebase.remoteconfig.FirebaseRemoteConfig;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzajx implements zzake {
    private final long[] zza;
    private final long[] zzb;
    private final long zzc;

    private zzajx(long[] jArr, long[] jArr2, long j) {
        this.zza = jArr;
        this.zzb = jArr2;
        this.zzc = j == -9223372036854775807L ? zzfk.zzq(jArr2[jArr2.length - 1]) : j;
    }

    public static zzajx zzd(long j, zzajb zzajbVar, long j2) {
        int[] iArr = zzajbVar.zzd;
        int length = iArr.length;
        int i = length + 1;
        long[] jArr = new long[i];
        long[] jArr2 = new long[i];
        jArr[0] = j;
        long j3 = 0;
        jArr2[0] = 0;
        for (int i2 = 1; i2 <= length; i2++) {
            int i3 = i2 - 1;
            j += (long) (zzajbVar.zzb + iArr[i3]);
            j3 += (long) (zzajbVar.zzc + zzajbVar.zze[i3]);
            jArr[i2] = j;
            jArr2[i2] = j3;
        }
        return new zzajx(jArr, jArr2, j2);
    }

    private static Pair zzh(long j, long[] jArr, long[] jArr2) {
        int iZzm = zzfk.zzm(jArr, j, true, true);
        long j2 = jArr[iZzm];
        long j3 = jArr2[iZzm];
        int i = iZzm + 1;
        if (i == jArr.length) {
            return Pair.create(Long.valueOf(j2), Long.valueOf(j3));
        }
        long j4 = jArr[i];
        return Pair.create(Long.valueOf(j), Long.valueOf(((long) ((j4 == j2 ? FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE : (j - j2) / (j4 - j2)) * (jArr2[i] - j3))) + j3));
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
        String str = zzfk.zza;
        Pair pairZzh = zzh(zzfk.zzp(Math.max(0L, Math.min(j, this.zzc))), this.zzb, this.zza);
        zzagk zzagkVar = new zzagk(zzfk.zzq(((Long) pairZzh.first).longValue()), ((Long) pairZzh.second).longValue());
        return new zzagh(zzagkVar, zzagkVar);
    }

    @Override // com.google.android.gms.internal.ads.zzake
    public final long zze(long j) {
        return zzfk.zzq(((Long) zzh(j, this.zza, this.zzb).second).longValue());
    }

    @Override // com.google.android.gms.internal.ads.zzake
    public final long zzf() {
        return -1L;
    }

    @Override // com.google.android.gms.internal.ads.zzake
    public final int zzg() {
        return C.RATE_UNSET_INT;
    }
}
