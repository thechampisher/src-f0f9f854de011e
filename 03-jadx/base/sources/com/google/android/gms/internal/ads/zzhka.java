package com.google.android.gms.internal.ads;

import java.util.Arrays;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzhka {
    final zzhkb zza;
    final long[] zzb;

    zzhka() {
        this(new zzhkb(), new long[10]);
    }

    zzhka(zzhkb zzhkbVar, long[] jArr) {
        this.zza = zzhkbVar;
        this.zzb = jArr;
    }

    zzhka(zzhka zzhkaVar) {
        this.zza = new zzhkb(zzhkaVar.zza);
        this.zzb = Arrays.copyOf(zzhkaVar.zzb, 10);
    }
}
