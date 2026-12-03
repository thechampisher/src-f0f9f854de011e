package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzhkc {
    final zzhkb zza;
    final long[] zzb;

    zzhkc() {
        this(new zzhkb(), new long[10]);
    }

    zzhkc(zzhkb zzhkbVar, long[] jArr) {
        this.zza = zzhkbVar;
        this.zzb = jArr;
    }

    static /* synthetic */ zzhkc zza(zzhkc zzhkcVar, zzhka zzhkaVar) {
        zzb(zzhkcVar, zzhkaVar);
        return zzhkcVar;
    }

    private static zzhkc zzb(zzhkc zzhkcVar, zzhka zzhkaVar) {
        zzhkb zzhkbVar = zzhkaVar.zza;
        zzhkb zzhkbVar2 = zzhkcVar.zza;
        long[] jArr = zzhkbVar2.zza;
        long[] jArr2 = zzhkbVar.zza;
        long[] jArr3 = zzhkaVar.zzb;
        zzhkk.zze(jArr, jArr2, jArr3);
        long[] jArr4 = zzhkbVar2.zzb;
        long[] jArr5 = zzhkbVar.zzb;
        long[] jArr6 = zzhkbVar.zzc;
        zzhkk.zze(jArr4, jArr5, jArr6);
        zzhkk.zze(zzhkbVar2.zzc, jArr6, jArr3);
        zzhkk.zze(zzhkcVar.zzb, jArr2, jArr5);
        return zzhkcVar;
    }

    zzhkc(zzhka zzhkaVar) {
        this();
        zzb(this, zzhkaVar);
    }
}
