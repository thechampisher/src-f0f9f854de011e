package com.google.android.gms.internal.ads;

import androidx.media3.common.MimeTypes;
import java.io.IOException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzahz implements zzaff {
    private zzafi zzb;
    private zzaig zzc;
    private zzafg zzd;
    private zzago zze;
    private zzalm zzf;
    private int zzh;
    private long zzi;
    private int zzj;
    private final zzes zza = new zzes(16);
    private long zzk = -1;
    private int zzg = 0;

    @Override // com.google.android.gms.internal.ads.zzaff
    public final boolean zza(zzafg zzafgVar) throws IOException {
        int i;
        zzes zzesVar = new zzes(16);
        boolean z = true;
        while (true) {
            zzesVar.zza(8);
            if (!zzafgVar.zzh(zzesVar.zzi(), 0, 8, true)) {
                return false;
            }
            long jZzz = zzesVar.zzz();
            int iZzB = zzesVar.zzB();
            if (jZzz != 1) {
                i = 8;
            } else {
                if (!zzafgVar.zzh(zzesVar.zzi(), 8, 8, true)) {
                    return false;
                }
                jZzz = zzesVar.zzJ();
                i = 16;
            }
            long j = i;
            if (jZzz < j) {
                return false;
            }
            int i2 = (int) (jZzz - j);
            if (z) {
                if (iZzB != 1718909296 || i2 < 8) {
                    return false;
                }
                zzesVar.zza(4);
                zzaew zzaewVar = (zzaew) zzafgVar;
                zzaewVar.zzh(zzesVar.zzi(), 0, 4, false);
                if (zzesVar.zzB() != 1751476579) {
                    return false;
                }
                zzaewVar.zzj(i2 - 4, false);
            } else {
                if (iZzB == 1836086884) {
                    return true;
                }
                if (i2 != 0) {
                    ((zzaew) zzafgVar).zzj(i2, false);
                }
            }
            z = false;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final void zzc(zzafi zzafiVar) {
        this.zzb = zzafiVar;
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final void zzf() {
        if (this.zzf != null) {
            this.zzf = null;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final void zze(long j, long j2) {
        if (j != 0) {
            if (this.zzg == 3) {
                zzalm zzalmVar = this.zzf;
                zzalmVar.getClass();
                zzalmVar.zze(j, j2);
                return;
            }
            return;
        }
        this.zzg = 0;
        this.zzj = 0;
        this.zzk = -1L;
        if (this.zzf != null) {
            this.zzf = null;
        }
    }

    private final void zzh() {
        zzafi zzafiVar = this.zzb;
        zzafiVar.getClass();
        zzafiVar.zzv();
        this.zzb.zzw(new zzagi(-9223372036854775807L, 0L));
        this.zzg = 4;
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final int zzd(zzafg zzafgVar, zzagg zzaggVar) throws IOException {
        while (true) {
            int i = this.zzg;
            if (i == 0) {
                if (this.zzj == 0) {
                    zzes zzesVar = this.zza;
                    if (!zzafgVar.zzb(zzesVar.zzi(), 0, 8, true)) {
                        zzh();
                        return -1;
                    }
                    this.zzj = 8;
                    zzesVar.zzh(0);
                    this.zzi = zzesVar.zzz();
                    this.zzh = zzesVar.zzB();
                }
                long jZzJ = this.zzi;
                if (jZzJ == 1) {
                    zzes zzesVar2 = this.zza;
                    zzafgVar.zzc(zzesVar2.zzi(), 8, 8);
                    this.zzj += 8;
                    jZzJ = zzesVar2.zzJ();
                    this.zzi = jZzJ;
                }
                if (this.zzh == 1836086884) {
                    long jZzn = zzafgVar.zzn();
                    this.zzk = jZzn;
                    long j = this.zzj;
                    zzaig zzaigVar = new zzaig(0L, jZzn - j, -9223372036854775807L, jZzn, jZzJ - j);
                    this.zzc = zzaigVar;
                    zzafi zzafiVar = this.zzb;
                    zzafiVar.getClass();
                    zzags zzagsVarZzu = zzafiVar.zzu(1024, 4);
                    zzt zztVar = new zzt();
                    zztVar.zzm(MimeTypes.IMAGE_HEIC);
                    zztVar.zzl(new zzap(-9223372036854775807L, zzaigVar));
                    zzagsVarZzu.zzz(zztVar.zzN());
                    this.zzg = 2;
                } else {
                    this.zzg = 1;
                }
            } else if (i == 1) {
                zzafgVar.zzf((int) (this.zzi - ((long) this.zzj)));
                this.zzj = 0;
                this.zzg = 0;
            } else {
                if (i != 2) {
                    if (i != 3) {
                        return -1;
                    }
                    if (this.zze == null || zzafgVar != this.zzd) {
                        this.zzd = zzafgVar;
                        this.zze = new zzago(zzafgVar, this.zzk);
                    }
                    zzalm zzalmVar = this.zzf;
                    zzalmVar.getClass();
                    int iZzd = zzalmVar.zzd(this.zze, zzaggVar);
                    if (iZzd == 1) {
                        zzaggVar.zza += this.zzk;
                    }
                    return iZzd;
                }
                if (this.zzf == null) {
                    this.zzf = new zzalm(zzamt.zza, 8);
                }
                zzago zzagoVar = new zzago(zzafgVar, this.zzk);
                this.zze = zzagoVar;
                if (this.zzf.zza(zzagoVar)) {
                    zzalm zzalmVar2 = this.zzf;
                    long j2 = this.zzk;
                    zzafi zzafiVar2 = this.zzb;
                    zzafiVar2.getClass();
                    zzalmVar2.zzc(new zzagq(j2, zzafiVar2));
                    this.zzg = 3;
                } else {
                    zzh();
                }
            }
        }
    }
}
