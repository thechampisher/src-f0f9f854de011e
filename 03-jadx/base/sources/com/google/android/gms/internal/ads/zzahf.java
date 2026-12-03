package com.google.android.gms.internal.ads;

import androidx.media3.extractor.avi.AviExtractor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzahf implements zzahb {
    public final int zza;
    public final int zzb;
    public final int zzc;

    private zzahf(int i, int i2, int i3, int i4) {
        this.zza = i;
        this.zzb = i2;
        this.zzc = i3;
    }

    public static zzahf zzb(zzes zzesVar) {
        int iZzC = zzesVar.zzC();
        zzesVar.zzk(8);
        int iZzC2 = zzesVar.zzC();
        int iZzC3 = zzesVar.zzC();
        zzesVar.zzk(4);
        int iZzC4 = zzesVar.zzC();
        zzesVar.zzk(12);
        return new zzahf(iZzC, iZzC2, iZzC3, iZzC4);
    }

    @Override // com.google.android.gms.internal.ads.zzahb
    public final int zza() {
        return AviExtractor.FOURCC_avih;
    }
}
