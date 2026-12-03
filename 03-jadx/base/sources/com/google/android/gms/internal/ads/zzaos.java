package com.google.android.gms.internal.ads;

import java.io.IOException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzaos implements zzaff {
    private final zzaot zza = new zzaot(null, 0, "audio/ac3");
    private final zzes zzb = new zzes(2786);
    private boolean zzc;

    static {
        int i = zzaor.zza;
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final boolean zza(zzafg zzafgVar) throws IOException {
        zzaew zzaewVar;
        zzes zzesVar = new zzes(10);
        int i = 0;
        while (true) {
            zzaewVar = (zzaew) zzafgVar;
            zzaewVar.zzh(zzesVar.zzi(), 0, 10, false);
            zzesVar.zzh(0);
            if (zzesVar.zzx() != 4801587) {
                break;
            }
            zzesVar.zzk(3);
            int iZzG = zzesVar.zzG();
            i += iZzG + 10;
            zzaewVar.zzj(iZzG, false);
        }
        zzafgVar.zzl();
        zzaewVar.zzj(i, false);
        int i2 = 0;
        int i3 = i;
        while (true) {
            zzaewVar.zzh(zzesVar.zzi(), 0, 6, false);
            zzesVar.zzh(0);
            if (zzesVar.zzt() != 2935) {
                zzafgVar.zzl();
                i3++;
                if (i3 - i >= 8192) {
                    return false;
                }
                zzaewVar.zzj(i3, false);
                i2 = 0;
            } else {
                i2++;
                if (i2 >= 4) {
                    return true;
                }
                int iZzd = zzaeg.zzd(zzesVar.zzi());
                if (iZzd == -1) {
                    return false;
                }
                zzaewVar.zzj(iZzd - 6, false);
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
        int iZza = zzafgVar.zza(zzesVar.zzi(), 0, 2786);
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
