package com.google.android.gms.internal.ads;

import androidx.media3.common.MimeTypes;
import java.util.Collections;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzahs extends zzahx {
    private static final int[] zzb = {5512, 11025, 22050, 44100};
    private boolean zzc;
    private boolean zzd;
    private int zze;

    public zzahs(zzags zzagsVar) {
        super(zzagsVar);
    }

    @Override // com.google.android.gms.internal.ads.zzahx
    protected final boolean zza(zzes zzesVar) throws zzahw {
        if (this.zzc) {
            zzesVar.zzk(1);
        } else {
            int iZzs = zzesVar.zzs();
            int i = iZzs >> 4;
            this.zze = i;
            if (i == 2) {
                int i2 = zzb[(iZzs >> 2) & 3];
                zzt zztVar = new zzt();
                zztVar.zzm(MimeTypes.VIDEO_FLV);
                zztVar.zzn("audio/mpeg");
                zztVar.zzF(1);
                zztVar.zzG(i2);
                this.zza.zzz(zztVar.zzN());
                this.zzd = true;
            } else if (i == 7 || i == 8) {
                zzt zztVar2 = new zzt();
                zztVar2.zzm(MimeTypes.VIDEO_FLV);
                zztVar2.zzn(i == 7 ? "audio/g711-alaw" : "audio/g711-mlaw");
                zztVar2.zzF(1);
                zztVar2.zzG(8000);
                this.zza.zzz(zztVar2.zzN());
                this.zzd = true;
            } else if (i != 10) {
                StringBuilder sb = new StringBuilder(String.valueOf(i).length() + 28);
                sb.append("Audio format not supported: ");
                sb.append(i);
                throw new zzahw(sb.toString());
            }
            this.zzc = true;
        }
        return true;
    }

    @Override // com.google.android.gms.internal.ads.zzahx
    protected final boolean zzb(zzes zzesVar, long j) throws zzat {
        if (this.zze == 2) {
            int iZzd = zzesVar.zzd();
            zzags zzagsVar = this.zza;
            zzagsVar.zzc(zzesVar, iZzd);
            zzagsVar.zze(j, 1, iZzd, 0, null);
            return true;
        }
        int iZzs = zzesVar.zzs();
        if (iZzs != 0 || this.zzd) {
            if (this.zze == 10 && iZzs != 1) {
                return false;
            }
            int iZzd2 = zzesVar.zzd();
            zzags zzagsVar2 = this.zza;
            zzagsVar2.zzc(zzesVar, iZzd2);
            zzagsVar2.zze(j, 1, iZzd2, 0, null);
            return true;
        }
        int iZzd3 = zzesVar.zzd();
        byte[] bArr = new byte[iZzd3];
        zzesVar.zzm(bArr, 0, iZzd3);
        zzaed zzaedVarZza = zzaee.zza(bArr);
        zzt zztVar = new zzt();
        zztVar.zzm(MimeTypes.VIDEO_FLV);
        zztVar.zzn("audio/mp4a-latm");
        zztVar.zzk(zzaedVarZza.zzc);
        zztVar.zzF(zzaedVarZza.zzb);
        zztVar.zzG(zzaedVarZza.zza);
        zztVar.zzq(Collections.singletonList(bArr));
        this.zza.zzz(zztVar.zzN());
        this.zzd = true;
        return false;
    }
}
