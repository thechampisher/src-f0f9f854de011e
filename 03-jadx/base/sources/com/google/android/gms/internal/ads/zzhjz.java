package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzhjz extends zzhjy {
    private final long[] zzd;

    zzhjz() {
        super(new long[10], new long[10], new long[10]);
        this.zzd = new long[10];
    }

    @Override // com.google.android.gms.internal.ads.zzhjy
    public final void zza(long[] jArr, long[] jArr2) {
        zzhkk.zze(jArr, jArr2, this.zzd);
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    zzhjz(zzhkc zzhkcVar) {
        super(new long[10], new long[10], new long[10]);
        long[] jArr = new long[10];
        this.zzd = jArr;
        long[] jArr2 = this.zza;
        zzhkb zzhkbVar = zzhkcVar.zza;
        zzhkk.zza(jArr2, zzhkbVar.zzb, zzhkbVar.zza);
        long[] jArr3 = this.zzb;
        zzhkb zzhkbVar2 = zzhkcVar.zza;
        zzhkk.zzb(jArr3, zzhkbVar2.zzb, zzhkbVar2.zza);
        System.arraycopy(zzhkcVar.zza.zzc, 0, jArr, 0, 10);
        zzhkk.zze(this.zzc, zzhkcVar.zzb, zzhkf.zzb);
    }
}
