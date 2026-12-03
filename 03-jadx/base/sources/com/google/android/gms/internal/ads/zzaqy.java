package com.google.android.gms.internal.ads;

import androidx.media3.common.MimeTypes;
import java.io.IOException;
import java.math.RoundingMode;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzaqy implements zzaqx {
    private final zzafi zza;
    private final zzags zzb;
    private final zzarb zzc;
    private final zzv zzd;
    private final int zze;
    private long zzf;
    private int zzg;
    private long zzh;

    public zzaqy(zzafi zzafiVar, zzags zzagsVar, zzarb zzarbVar, String str, int i) throws zzat {
        this.zza = zzafiVar;
        this.zzb = zzagsVar;
        this.zzc = zzarbVar;
        int i2 = zzarbVar.zzb * zzarbVar.zze;
        int i3 = zzarbVar.zzd;
        int i4 = i2 / 8;
        if (i3 != i4) {
            StringBuilder sb = new StringBuilder(String.valueOf(i4).length() + 28 + String.valueOf(i3).length());
            sb.append("Expected block size: ");
            sb.append(i4);
            sb.append("; got: ");
            sb.append(i3);
            throw zzat.zzb(sb.toString(), null);
        }
        int i5 = zzarbVar.zzc * i4;
        int i6 = i5 * 8;
        int iMax = Math.max(i4, i5 / 10);
        this.zze = iMax;
        zzt zztVar = new zzt();
        zztVar.zzm(MimeTypes.AUDIO_WAV);
        zztVar.zzn(str);
        zztVar.zzi(i6);
        zztVar.zzj(i6);
        zztVar.zzo(iMax);
        zztVar.zzF(zzarbVar.zzb);
        zztVar.zzG(zzarbVar.zzc);
        zztVar.zzH(i);
        this.zzd = zztVar.zzN();
    }

    @Override // com.google.android.gms.internal.ads.zzaqx
    public final void zza(long j) {
        this.zzf = j;
        this.zzg = 0;
        this.zzh = 0L;
    }

    @Override // com.google.android.gms.internal.ads.zzaqx
    public final void zzb(int i, long j) {
        zzare zzareVar = new zzare(this.zzc, 1, i, j);
        this.zza.zzw(zzareVar);
        zzags zzagsVar = this.zzb;
        zzagsVar.zzz(this.zzd);
        zzagsVar.zzN(zzareVar.zza());
    }

    @Override // com.google.android.gms.internal.ads.zzaqx
    public final boolean zzc(zzafg zzafgVar, long j) throws IOException {
        int i;
        int i2;
        long j2 = j;
        while (j2 > 0 && (i = this.zzg) < (i2 = this.zze)) {
            int iZza = this.zzb.zza(zzafgVar, (int) Math.min(i2 - i, j2), true);
            if (iZza == -1) {
                j2 = 0;
            } else {
                this.zzg += iZza;
                j2 -= (long) iZza;
            }
        }
        zzarb zzarbVar = this.zzc;
        int i3 = this.zzg;
        int i4 = zzarbVar.zzd;
        int i5 = i3 / i4;
        if (i5 > 0) {
            long jZzt = this.zzf + zzfk.zzt(this.zzh, 1000000L, zzarbVar.zzc, RoundingMode.DOWN);
            int i6 = i5 * i4;
            int i7 = this.zzg - i6;
            this.zzb.zze(jZzt, 1, i6, i7, null);
            this.zzh += (long) i5;
            this.zzg = i7;
        }
        return j2 <= 0;
    }
}
