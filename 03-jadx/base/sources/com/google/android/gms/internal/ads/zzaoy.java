package com.google.android.gms.internal.ads;

import java.io.IOException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzaoy implements zzaff {
    private final zzaoz zza;
    private final zzes zzb;
    private final zzes zzc;
    private final zzer zzd;
    private zzafi zze;
    private long zzf;
    private long zzg;
    private boolean zzh;
    private boolean zzi;

    static {
        int i = zzaox.zza;
    }

    public zzaoy() {
        throw null;
    }

    public zzaoy(int i) {
        this.zza = new zzaoz(true, null, 0, "audio/mp4a-latm");
        this.zzb = new zzes(2048);
        this.zzg = -1L;
        zzes zzesVar = new zzes(10);
        this.zzc = zzesVar;
        byte[] bArrZzi = zzesVar.zzi();
        this.zzd = new zzer(bArrZzi, bArrZzi.length);
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final boolean zza(zzafg zzafgVar) throws IOException {
        zzes zzesVar;
        zzaew zzaewVar;
        int i = 0;
        while (true) {
            zzesVar = this.zzc;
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
        if (this.zzg == -1) {
            this.zzg = i;
        }
        int i2 = 0;
        int i3 = 0;
        int i4 = i;
        do {
            zzaewVar.zzh(zzesVar.zzi(), 0, 2, false);
            zzesVar.zzh(0);
            if (zzaoz.zzf(zzesVar.zzt())) {
                i2++;
                if (i2 >= 4 && i3 > 188) {
                    return true;
                }
                zzaewVar.zzh(zzesVar.zzi(), 0, 4, false);
                zzer zzerVar = this.zzd;
                zzerVar.zzf(14);
                int iZzj = zzerVar.zzj(13);
                if (iZzj <= 6) {
                    i4++;
                    zzafgVar.zzl();
                    zzaewVar.zzj(i4, false);
                } else {
                    zzaewVar.zzj(iZzj - 6, false);
                    i3 += iZzj;
                }
            } else {
                i4++;
                zzafgVar.zzl();
                zzaewVar.zzj(i4, false);
            }
            i2 = 0;
            i3 = 0;
        } while (i4 - i < 8192);
        return false;
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final void zzc(zzafi zzafiVar) {
        this.zze = zzafiVar;
        this.zza.zzb(zzafiVar, new zzaqr(Integer.MIN_VALUE, 0, 1));
        zzafiVar.zzv();
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final int zzd(zzafg zzafgVar, zzagg zzaggVar) throws IOException {
        this.zze.getClass();
        zzes zzesVar = this.zzb;
        int iZza = zzafgVar.zza(zzesVar.zzi(), 0, 2048);
        if (!this.zzi) {
            this.zze.zzw(new zzagi(-9223372036854775807L, 0L));
            this.zzi = true;
        }
        if (iZza == -1) {
            return -1;
        }
        zzesVar.zzh(0);
        zzesVar.zzf(iZza);
        if (!this.zzh) {
            this.zza.zzc(this.zzf, 4);
            this.zzh = true;
        }
        this.zza.zzd(zzesVar);
        return 0;
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final void zze(long j, long j2) {
        this.zzh = false;
        this.zza.zza();
        this.zzf = j2;
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final void zzf() {
    }
}
