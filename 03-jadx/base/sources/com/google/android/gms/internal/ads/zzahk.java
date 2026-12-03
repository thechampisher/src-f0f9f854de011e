package com.google.android.gms.internal.ads;

import androidx.media3.extractor.avi.AviExtractor;
import java.nio.charset.StandardCharsets;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzahk implements zzahb {
    public final String zza;

    private zzahk(String str) {
        this.zza = str;
    }

    public static zzahk zzb(zzes zzesVar) {
        return new zzahk(zzesVar.zzK(zzesVar.zzd(), StandardCharsets.UTF_8));
    }

    @Override // com.google.android.gms.internal.ads.zzahb
    public final int zza() {
        return AviExtractor.FOURCC_strn;
    }
}
