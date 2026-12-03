package com.google.android.gms.internal.ads;

import java.io.IOException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public class zzaer {
    protected final zzael zza;
    protected final zzaeq zzb;
    protected zzaen zzc;
    private final int zzd;

    protected zzaer(zzaeo zzaeoVar, zzaeq zzaeqVar, long j, long j2, long j3, long j4, long j5, long j6, int i) {
        this.zzb = zzaeqVar;
        this.zzd = i;
        this.zza = new zzael(zzaeoVar, j, 0L, j3, j4, j5, j6);
    }

    protected static final int zzf(zzafg zzafgVar, long j, zzagg zzaggVar) {
        if (j == zzafgVar.zzn()) {
            return 0;
        }
        zzaggVar.zza = j;
        return 1;
    }

    protected static final boolean zzg(zzafg zzafgVar, long j) throws IOException {
        long jZzn = j - zzafgVar.zzn();
        if (jZzn < 0 || jZzn > 262144) {
            return false;
        }
        zzafgVar.zzf((int) jZzn);
        return true;
    }

    public final zzagj zza() {
        return this.zza;
    }

    public final void zzb(long j) {
        zzaen zzaenVar = this.zzc;
        if (zzaenVar == null || zzaenVar.zze() != j) {
            zzael zzaelVar = this.zza;
            this.zzc = new zzaen(j, zzaelVar.zzd(j), 0L, zzaelVar.zze(), zzaelVar.zzf(), zzaelVar.zzg(), zzaelVar.zzh());
        }
    }

    public final boolean zzc() {
        return this.zzc != null;
    }

    public final int zzd(zzafg zzafgVar, zzagg zzaggVar) throws IOException {
        while (true) {
            zzaen zzaenVar = this.zzc;
            zzaenVar.getClass();
            long jZzb = zzaenVar.zzb();
            long jZzc = zzaenVar.zzc();
            long jZzh = zzaenVar.zzh();
            if (jZzc - jZzb <= this.zzd) {
                zze(false, jZzb);
                return zzf(zzafgVar, jZzb, zzaggVar);
            }
            if (!zzg(zzafgVar, jZzh)) {
                return zzf(zzafgVar, jZzh, zzaggVar);
            }
            zzafgVar.zzl();
            zzaep zzaepVarZza = this.zzb.zza(zzafgVar, zzaenVar.zzd());
            int iZzd = zzaepVarZza.zzd();
            if (iZzd == -3) {
                zze(false, jZzh);
                return zzf(zzafgVar, jZzh, zzaggVar);
            }
            if (iZzd == -2) {
                zzaenVar.zzf(zzaepVarZza.zze(), zzaepVarZza.zzf());
            } else {
                if (iZzd != -1) {
                    zzg(zzafgVar, zzaepVarZza.zzf());
                    zze(true, zzaepVarZza.zzf());
                    return zzf(zzafgVar, zzaepVarZza.zzf(), zzaggVar);
                }
                zzaenVar.zzg(zzaepVarZza.zze(), zzaepVarZza.zzf());
            }
        }
    }

    protected final void zze(boolean z, long j) {
        this.zzc = null;
        this.zzb.zzb();
    }
}
