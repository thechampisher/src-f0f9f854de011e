package com.google.android.gms.internal.ads;

import java.io.IOException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzaov implements zzaff {
    private final zzaow zza = new zzaow(null, 0, "audio/ac4");
    private final zzes zzb = new zzes(16384);
    private boolean zzc;

    static {
        int i = zzaou.zza;
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final boolean zza(zzafg zzafgVar) throws IOException {
        zzaew zzaewVar;
        int i;
        zzes zzesVar = new zzes(10);
        int i2 = 0;
        while (true) {
            zzaewVar = (zzaew) zzafgVar;
            zzaewVar.zzh(zzesVar.zzi(), 0, 10, false);
            zzesVar.zzh(0);
            if (zzesVar.zzx() != 4801587) {
                break;
            }
            zzesVar.zzk(3);
            int iZzG = zzesVar.zzG();
            i2 += iZzG + 10;
            zzaewVar.zzj(iZzG, false);
        }
        zzafgVar.zzl();
        zzaewVar.zzj(i2, false);
        int i3 = 0;
        int i4 = i2;
        while (true) {
            int i5 = 7;
            zzaewVar.zzh(zzesVar.zzi(), 0, 7, false);
            zzesVar.zzh(0);
            int iZzt = zzesVar.zzt();
            if (iZzt == 44096 || iZzt == 44097) {
                i3++;
                if (i3 >= 4) {
                    return true;
                }
                byte[] bArrZzi = zzesVar.zzi();
                int i6 = zzaej.zza;
                if (bArrZzi.length < 7) {
                    i = -1;
                } else {
                    int i7 = ((bArrZzi[2] & 255) << 8) | (bArrZzi[3] & 255);
                    if (i7 == 65535) {
                        i7 = ((bArrZzi[4] & 255) << 16) | ((bArrZzi[5] & 255) << 8) | (bArrZzi[6] & 255);
                    } else {
                        i5 = 4;
                    }
                    if (iZzt == 44097) {
                        i5 += 2;
                    }
                    i = i7 + i5;
                }
                if (i == -1) {
                    return false;
                }
                zzaewVar.zzj(i - 7, false);
            } else {
                zzafgVar.zzl();
                i4++;
                if (i4 - i2 >= 8192) {
                    return false;
                }
                zzaewVar.zzj(i4, false);
                i3 = 0;
            }
        }
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final void zzc(zzafi zzafiVar) {
        this.zza.zzb(zzafiVar, new zzaqr(Integer.MIN_VALUE, 0, 1));
        zzafiVar.zzv();
        zzafiVar.zzw(new zzagi(-9223372036854775807L, 0L));
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final int zzd(zzafg zzafgVar, zzagg zzaggVar) throws IOException {
        zzes zzesVar = this.zzb;
        int iZza = zzafgVar.zza(zzesVar.zzi(), 0, 16384);
        if (iZza == -1) {
            return -1;
        }
        zzesVar.zzh(0);
        zzesVar.zzf(iZza);
        if (!this.zzc) {
            this.zza.zzc(0L, 4);
            this.zzc = true;
        }
        this.zza.zzd(zzesVar);
        return 0;
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final void zze(long j, long j2) {
        this.zzc = false;
        this.zza.zza();
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final void zzf() {
    }
}
