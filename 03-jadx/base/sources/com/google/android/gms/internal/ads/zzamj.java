package com.google.android.gms.internal.ads;

import java.io.IOException;
import org.checkerframework.checker.nullness.qual.EnsuresNonNullIf;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
abstract class zzamj {
    private zzags zzb;
    private zzafi zzc;
    private zzamf zzd;
    private long zze;
    private long zzf;
    private long zzg;
    private int zzh;
    private int zzi;
    private long zzk;
    private boolean zzl;
    private boolean zzm;
    private final zzamd zza = new zzamd();
    private zzamh zzj = new zzamh();

    protected void zza(boolean z) {
        int i;
        if (z) {
            this.zzj = new zzamh();
            this.zzf = 0L;
            i = 0;
        } else {
            i = 1;
        }
        this.zzh = i;
        this.zze = -1L;
        this.zzg = 0L;
    }

    protected abstract long zzb(zzes zzesVar);

    @EnsuresNonNullIf(expression = {"#3.format"}, result = false)
    protected abstract boolean zzc(zzes zzesVar, long j, zzamh zzamhVar) throws IOException;

    final void zze(zzafi zzafiVar, zzags zzagsVar) {
        this.zzc = zzafiVar;
        this.zzb = zzagsVar;
        zza(true);
    }

    final void zzf(long j, long j2) {
        this.zza.zza();
        if (j == 0) {
            zza(!this.zzl);
            return;
        }
        if (this.zzh != 0) {
            this.zze = zzi(j2);
            zzamf zzamfVar = this.zzd;
            String str = zzfk.zza;
            zzamfVar.zzb(this.zze);
            this.zzh = 2;
        }
    }

    final int zzg(zzafg zzafgVar, zzagg zzaggVar) throws IOException {
        this.zzb.getClass();
        String str = zzfk.zza;
        int i = this.zzh;
        if (i != 0) {
            if (i == 1) {
                zzafgVar.zzf((int) this.zzf);
                this.zzh = 2;
                return 0;
            }
            if (i != 2) {
                return -1;
            }
            long jZza = this.zzd.zza(zzafgVar);
            if (jZza >= 0) {
                zzaggVar.zza = jZza;
                return 1;
            }
            if (jZza < -1) {
                zzj(-(jZza + 2));
            }
            if (!this.zzl) {
                zzagj zzagjVarZzc = this.zzd.zzc();
                zzagjVarZzc.getClass();
                this.zzc.zzw(zzagjVarZzc);
                this.zzb.zzN(zzagjVarZzc.zza());
                this.zzl = true;
            }
            if (this.zzk <= 0 && !this.zza.zzb(zzafgVar)) {
                this.zzh = 3;
                return -1;
            }
            this.zzk = 0L;
            zzes zzesVarZzd = this.zza.zzd();
            long jZzb = zzb(zzesVarZzd);
            if (jZzb >= 0) {
                long j = this.zzg;
                if (j + jZzb >= this.zze) {
                    long jZzh = zzh(j);
                    this.zzb.zzc(zzesVarZzd, zzesVarZzd.zze());
                    this.zzb.zze(jZzh, 1, zzesVarZzd.zze(), 0, null);
                    this.zze = -1L;
                }
            }
            this.zzg += jZzb;
            return 0;
        }
        while (true) {
            zzamd zzamdVar = this.zza;
            if (!zzamdVar.zzb(zzafgVar)) {
                this.zzh = 3;
                return -1;
            }
            long jZzn = zzafgVar.zzn();
            long j2 = this.zzf;
            this.zzk = jZzn - j2;
            if (!zzc(zzamdVar.zzd(), j2, this.zzj)) {
                zzv zzvVar = this.zzj.zza;
                this.zzi = zzvVar.zzH;
                if (!this.zzm) {
                    this.zzb.zzz(zzvVar);
                    this.zzm = true;
                }
                zzamf zzamfVar = this.zzj.zzb;
                if (zzamfVar != null) {
                    this.zzd = zzamfVar;
                } else if (zzafgVar.zzo() == -1) {
                    this.zzd = new zzami(null);
                } else {
                    zzame zzameVarZzc = zzamdVar.zzc();
                    this.zzd = new zzaly(this, this.zzf, zzafgVar.zzo(), zzameVarZzc.zzd + zzameVarZzc.zze, zzameVarZzc.zzb, (zzameVarZzc.zza & 4) != 0);
                }
                this.zzh = 2;
                zzamdVar.zze();
                return 0;
            }
            this.zzf = zzafgVar.zzn();
        }
    }

    protected final long zzh(long j) {
        return (j * 1000000) / ((long) this.zzi);
    }

    protected final long zzi(long j) {
        return (((long) this.zzi) * j) / 1000000;
    }

    protected void zzj(long j) {
        this.zzg = j;
    }
}
