package com.google.android.gms.internal.ads;

import androidx.media3.common.MimeTypes;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzapn implements zzapd {
    private zzags zzc;
    private boolean zzd;
    private int zzf;
    private int zzg;
    private final String zza = MimeTypes.VIDEO_MP2T;
    private final zzes zzb = new zzes(10);
    private long zze = -9223372036854775807L;

    public zzapn(String str) {
    }

    @Override // com.google.android.gms.internal.ads.zzapd
    public final void zza() {
        this.zzd = false;
        this.zze = -9223372036854775807L;
    }

    @Override // com.google.android.gms.internal.ads.zzapd
    public final void zzb(zzafi zzafiVar, zzaqr zzaqrVar) {
        zzaqrVar.zza();
        zzags zzagsVarZzu = zzafiVar.zzu(zzaqrVar.zzb(), 5);
        this.zzc = zzagsVarZzu;
        zzt zztVar = new zzt();
        zztVar.zza(zzaqrVar.zzc());
        zztVar.zzm(this.zza);
        zztVar.zzn("application/id3");
        zzagsVarZzu.zzz(zztVar.zzN());
    }

    @Override // com.google.android.gms.internal.ads.zzapd
    public final void zzc(long j, int i) {
        if ((i & 4) == 0) {
            return;
        }
        this.zzd = true;
        this.zze = j;
        this.zzf = 0;
        this.zzg = 0;
    }

    @Override // com.google.android.gms.internal.ads.zzapd
    public final void zzd(zzes zzesVar) {
        this.zzc.getClass();
        if (this.zzd) {
            int iZzd = zzesVar.zzd();
            int i = this.zzg;
            if (i < 10) {
                int iMin = Math.min(iZzd, 10 - i);
                byte[] bArrZzi = zzesVar.zzi();
                int iZzg = zzesVar.zzg();
                zzes zzesVar2 = this.zzb;
                System.arraycopy(bArrZzi, iZzg, zzesVar2.zzi(), this.zzg, iMin);
                if (this.zzg + iMin == 10) {
                    zzesVar2.zzh(0);
                    if (zzesVar2.zzs() != 73 || zzesVar2.zzs() != 68 || zzesVar2.zzs() != 51) {
                        zzef.zzc("Id3Reader", "Discarding invalid ID3 tag");
                        this.zzd = false;
                        return;
                    } else {
                        zzesVar2.zzk(3);
                        this.zzf = zzesVar2.zzG() + 10;
                    }
                }
            }
            int iMin2 = Math.min(iZzd, this.zzf - this.zzg);
            this.zzc.zzc(zzesVar, iMin2);
            this.zzg += iMin2;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzapd
    public final void zze(boolean z) {
        int i;
        this.zzc.getClass();
        if (this.zzd && (i = this.zzf) != 0 && this.zzg == i) {
            zzgsj.zzi(this.zze != -9223372036854775807L);
            this.zzc.zze(this.zze, 1, this.zzf, 0, null);
            this.zzd = false;
        }
    }
}
