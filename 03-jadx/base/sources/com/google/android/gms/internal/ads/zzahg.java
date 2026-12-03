package com.google.android.gms.internal.ads;

import androidx.media3.extractor.avi.AviExtractor;
import java.math.RoundingMode;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzahg implements zzahb {
    public final int zza;
    public final int zzb;
    public final int zzc;
    public final int zzd;
    public final int zze;
    public final int zzf;

    private zzahg(int i, int i2, int i3, int i4, int i5, int i6, int i7) {
        this.zza = i;
        this.zzb = i3;
        this.zzc = i4;
        this.zzd = i5;
        this.zze = i6;
        this.zzf = i7;
    }

    public static zzahg zzb(zzes zzesVar) {
        int iZzC = zzesVar.zzC();
        zzesVar.zzk(12);
        int iZzC2 = zzesVar.zzC();
        int iZzC3 = zzesVar.zzC();
        int iZzC4 = zzesVar.zzC();
        zzesVar.zzk(4);
        int iZzC5 = zzesVar.zzC();
        int iZzC6 = zzesVar.zzC();
        zzesVar.zzk(4);
        return new zzahg(iZzC, iZzC2, iZzC3, iZzC4, iZzC5, iZzC6, zzesVar.zzC());
    }

    @Override // com.google.android.gms.internal.ads.zzahb
    public final int zza() {
        return AviExtractor.FOURCC_strh;
    }

    public final int zzc() {
        int i = this.zza;
        if (i == 1935960438) {
            return 2;
        }
        if (i == 1935963489) {
            return 1;
        }
        if (i == 1937012852) {
            return 3;
        }
        String hexString = Integer.toHexString(i);
        String.valueOf(hexString);
        zzef.zzc("AviStreamHeaderChunk", "Found unsupported streamType fourCC: ".concat(String.valueOf(hexString)));
        return -1;
    }

    public final long zzd() {
        return zzfk.zzt(this.zzd, ((long) this.zzb) * 1000000, this.zzc, RoundingMode.DOWN);
    }
}
