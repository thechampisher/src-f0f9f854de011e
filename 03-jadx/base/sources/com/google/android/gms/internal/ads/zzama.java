package com.google.android.gms.internal.ads;

import androidx.media3.common.MimeTypes;
import java.util.Arrays;
import org.checkerframework.checker.nullness.qual.EnsuresNonNullIf;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzama extends zzamj {
    private zzafs zza;
    private zzalz zzb;

    zzama() {
    }

    private static boolean zzd(byte[] bArr) {
        return bArr[0] == -1;
    }

    @Override // com.google.android.gms.internal.ads.zzamj
    protected final void zza(boolean z) {
        super.zza(z);
        if (z) {
            this.zza = null;
            this.zzb = null;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzamj
    protected final long zzb(zzes zzesVar) {
        if (!zzd(zzesVar.zzi())) {
            return -1L;
        }
        int i = (zzesVar.zzi()[2] & 255) >> 4;
        if (i == 6) {
            zzesVar.zzk(4);
            zzesVar.zzO();
        } else if (i == 7) {
            i = 7;
            zzesVar.zzk(4);
            zzesVar.zzO();
        }
        int iZzc = zzafn.zzc(zzesVar, i);
        zzesVar.zzh(0);
        return iZzc;
    }

    @Override // com.google.android.gms.internal.ads.zzamj
    @EnsuresNonNullIf(expression = {"#3.format"}, result = false)
    protected final boolean zzc(zzes zzesVar, long j, zzamh zzamhVar) {
        byte[] bArrZzi = zzesVar.zzi();
        zzafs zzafsVar = this.zza;
        if (zzafsVar == null) {
            zzafs zzafsVar2 = new zzafs(bArrZzi, 17);
            this.zza = zzafsVar2;
            zzt zztVarZza = zzafsVar2.zzc(Arrays.copyOfRange(bArrZzi, 9, zzesVar.zze()), null).zza();
            zztVarZza.zzm(MimeTypes.AUDIO_OGG);
            zzamhVar.zza = zztVarZza.zzN();
            return true;
        }
        if ((bArrZzi[0] & 127) == 3) {
            zzafr zzafrVarZzc = zzafp.zzc(zzesVar);
            zzafs zzafsVarZze = zzafsVar.zze(zzafrVarZzc);
            this.zza = zzafsVarZze;
            this.zzb = new zzalz(zzafsVarZze, zzafrVarZzc);
            return true;
        }
        if (!zzd(bArrZzi)) {
            return true;
        }
        zzalz zzalzVar = this.zzb;
        if (zzalzVar != null) {
            zzalzVar.zzd(j);
            zzamhVar.zzb = this.zzb;
        }
        zzamhVar.zza.getClass();
        return false;
    }
}
