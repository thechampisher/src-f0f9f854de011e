package com.google.android.gms.internal.ads;

import java.io.IOException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzvx implements zzwr, zzwq {
    public final zzwr zza;
    long zzb;
    private zzwq zzc;
    private zzvw[] zzd = new zzvw[0];
    private long zze = 0;
    private long zzf = -9223372036854775807L;

    public zzvx(zzwr zzwrVar, boolean z, long j, long j2) {
        this.zza = zzwrVar;
        this.zzb = j2;
    }

    private static long zzq(long j, long j2, long j3) {
        long jMax = Math.max(j, j2);
        return j3 != Long.MIN_VALUE ? Math.min(jMax, j3) : jMax;
    }

    public final void zza(long j, long j2) {
        this.zzb = j2;
    }

    @Override // com.google.android.gms.internal.ads.zzwr
    public final void zzb(zzwq zzwqVar, long j) {
        this.zzc = zzwqVar;
        this.zza.zzb(this, j);
    }

    @Override // com.google.android.gms.internal.ads.zzwr
    public final void zzc() throws IOException {
        this.zza.zzc();
    }

    @Override // com.google.android.gms.internal.ads.zzwr
    public final zzyw zzd() {
        return this.zza.zzd();
    }

    @Override // com.google.android.gms.internal.ads.zzwr
    public final long zze(zzaal[] zzaalVarArr, boolean[] zArr, zzyl[] zzylVarArr, boolean[] zArr2, long j) {
        int length = zzylVarArr.length;
        this.zzd = new zzvw[length];
        zzyl[] zzylVarArr2 = new zzyl[length];
        int i = 0;
        while (true) {
            zzyl zzylVar = null;
            if (i >= zzylVarArr.length) {
                break;
            }
            zzvw[] zzvwVarArr = this.zzd;
            zzvw zzvwVar = (zzvw) zzylVarArr[i];
            zzvwVarArr[i] = zzvwVar;
            if (zzvwVar != null) {
                zzylVar = zzvwVar.zza;
            }
            zzylVarArr2[i] = zzylVar;
            i++;
        }
        long jZze = this.zza.zze(zzaalVarArr, zArr, zzylVarArr2, zArr2, j);
        long jZzq = zzq(jZze, j, this.zzb);
        long j2 = -9223372036854775807L;
        if (zzo()) {
            if (jZze < j) {
                j2 = jZzq;
                break;
            }
            if (jZze != 0) {
                for (zzaal zzaalVar : zzaalVarArr) {
                    if (zzaalVar != null) {
                        zzv zzvVarZzc = zzaalVar.zzc();
                        if (!zzas.zzd(zzvVarZzc.zzo, zzvVarZzc.zzk)) {
                            j2 = jZzq;
                            break;
                        }
                    }
                }
            }
        }
        this.zze = j2;
        for (int i2 = 0; i2 < zzylVarArr.length; i2++) {
            zzyl zzylVar2 = zzylVarArr2[i2];
            if (zzylVar2 == null) {
                this.zzd[i2] = null;
            } else {
                zzvw[] zzvwVarArr2 = this.zzd;
                zzvw zzvwVar2 = zzvwVarArr2[i2];
                if (zzvwVar2 == null || zzvwVar2.zza != zzylVar2) {
                    zzvwVarArr2[i2] = new zzvw(this, zzylVar2);
                }
            }
            zzylVarArr[i2] = this.zzd[i2];
        }
        return jZzq;
    }

    @Override // com.google.android.gms.internal.ads.zzwr
    public final void zzf(long j, boolean z) {
        this.zza.zzf(j, false);
    }

    @Override // com.google.android.gms.internal.ads.zzwr, com.google.android.gms.internal.ads.zzyn
    public final void zzg(long j) {
        this.zza.zzg(j);
    }

    @Override // com.google.android.gms.internal.ads.zzwr
    public final long zzh() {
        if (zzo()) {
            long j = this.zze;
            this.zze = -9223372036854775807L;
            this.zzf = j;
            long jZzh = zzh();
            return jZzh != -9223372036854775807L ? jZzh : j;
        }
        long jZzh2 = this.zza.zzh();
        if (jZzh2 == -9223372036854775807L) {
            return -9223372036854775807L;
        }
        long jZzq = zzq(jZzh2, 0L, this.zzb);
        if (jZzq == this.zzf) {
            return -9223372036854775807L;
        }
        this.zzf = jZzq;
        return jZzq;
    }

    @Override // com.google.android.gms.internal.ads.zzwr, com.google.android.gms.internal.ads.zzyn
    public final long zzi() {
        long jZzi = this.zza.zzi();
        if (jZzi != Long.MIN_VALUE) {
            long j = this.zzb;
            if (j == Long.MIN_VALUE || jZzi < j) {
                return jZzi;
            }
        }
        return Long.MIN_VALUE;
    }

    @Override // com.google.android.gms.internal.ads.zzwr
    public final long zzj(long j) {
        this.zze = -9223372036854775807L;
        for (zzvw zzvwVar : this.zzd) {
            if (zzvwVar != null) {
                zzvwVar.zza();
            }
        }
        return zzq(this.zza.zzj(j), 0L, this.zzb);
    }

    @Override // com.google.android.gms.internal.ads.zzwr
    public final long zzk(long j, zznb zznbVar) {
        if (j == 0) {
            return 0L;
        }
        long j2 = zznbVar.zzd;
        String str = zzfk.zza;
        long jMax = Math.max(0L, Math.min(j2, j));
        long j3 = zznbVar.zze;
        long j4 = this.zzb;
        long jMax2 = Math.max(0L, Math.min(j3, j4 == Long.MIN_VALUE ? Long.MAX_VALUE : j4 - j));
        if (jMax != j2 || jMax2 != j3) {
            zznbVar = new zznb(jMax, jMax2);
        }
        return this.zza.zzk(j, zznbVar);
    }

    @Override // com.google.android.gms.internal.ads.zzwr, com.google.android.gms.internal.ads.zzyn
    public final long zzl() {
        long jZzl = this.zza.zzl();
        if (jZzl != Long.MIN_VALUE) {
            long j = this.zzb;
            if (j == Long.MIN_VALUE || jZzl < j) {
                return jZzl;
            }
        }
        return Long.MIN_VALUE;
    }

    @Override // com.google.android.gms.internal.ads.zzwr, com.google.android.gms.internal.ads.zzyn
    public final boolean zzm(zzlt zzltVar) {
        return this.zza.zzm(zzltVar);
    }

    @Override // com.google.android.gms.internal.ads.zzwr, com.google.android.gms.internal.ads.zzyn
    public final boolean zzn() {
        return this.zza.zzn();
    }

    final boolean zzo() {
        return this.zze != -9223372036854775807L;
    }

    @Override // com.google.android.gms.internal.ads.zzym
    public final /* bridge */ /* synthetic */ void zzs(zzyn zzynVar) {
        zzwq zzwqVar = this.zzc;
        zzwqVar.getClass();
        zzwqVar.zzs(this);
    }

    @Override // com.google.android.gms.internal.ads.zzwq
    public final void zzp(zzwr zzwrVar) {
        zzwq zzwqVar = this.zzc;
        zzwqVar.getClass();
        zzwqVar.zzp(this);
    }
}
