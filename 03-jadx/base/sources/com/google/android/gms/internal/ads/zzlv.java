package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzlv {
    public final zzwr zza;
    public final Object zzb;
    public boolean zzd;
    public boolean zze;
    public boolean zzf;
    public zzlw zzg;
    public boolean zzh;
    private final zzmv[] zzj;
    private final zzaas zzk;
    private final zzmk zzl;
    private zzlv zzm;
    private zzaat zzo;
    private long zzp;
    private zzyw zzn = zzyw.zza;
    public final zzyl[] zzc = new zzyl[2];
    private final boolean[] zzi = new boolean[2];

    public zzlv(zzmv[] zzmvVarArr, long j, zzaas zzaasVar, zzaaw zzaawVar, zzmk zzmkVar, zzlw zzlwVar, zzaat zzaatVar, long j2) {
        this.zzj = zzmvVarArr;
        this.zzp = j;
        this.zzk = zzaasVar;
        this.zzl = zzmkVar;
        this.zzb = zzlwVar.zza.zza;
        this.zzg = zzlwVar;
        this.zzo = zzaatVar;
        zzwt zzwtVar = zzlwVar.zza;
        long j3 = zzlwVar.zzb;
        long j4 = zzlwVar.zzd;
        zzwr zzwrVarZze = zzmkVar.zze(zzwtVar, zzaawVar, j3);
        this.zza = j4 != -9223372036854775807L ? new zzvx(zzwrVarZze, true, 0L, j4) : zzwrVarZze;
    }

    private final void zzu() {
        if (!zzw()) {
            return;
        }
        int i = 0;
        while (true) {
            zzaat zzaatVar = this.zzo;
            if (i >= zzaatVar.zza) {
                return;
            }
            zzaatVar.zza(i);
            zzaal zzaalVar = this.zzo.zzc[i];
            i++;
        }
    }

    private final void zzv() {
        if (!zzw()) {
            return;
        }
        int i = 0;
        while (true) {
            zzaat zzaatVar = this.zzo;
            if (i >= zzaatVar.zza) {
                return;
            }
            zzaatVar.zza(i);
            zzaal zzaalVar = this.zzo.zzc[i];
            i++;
        }
    }

    private final boolean zzw() {
        return this.zzm == null;
    }

    public final long zza() {
        return this.zzp;
    }

    public final void zzb(long j) {
        this.zzp = j;
    }

    public final long zzc() {
        return this.zzg.zzb + this.zzp;
    }

    public final boolean zzd() {
        if (this.zze) {
            return !this.zzf || this.zza.zzi() == Long.MIN_VALUE;
        }
        return false;
    }

    public final boolean zze() {
        if (this.zze) {
            return zzd() || zzf() - this.zzg.zzb >= -9223372036854775807L;
        }
        return false;
    }

    public final long zzf() {
        if (!this.zze) {
            return this.zzg.zzb;
        }
        long jZzi = this.zzf ? this.zza.zzi() : Long.MIN_VALUE;
        return jZzi == Long.MIN_VALUE ? this.zzg.zze : jZzi;
    }

    public final long zzg() {
        if (this.zze) {
            return this.zza.zzl();
        }
        return 0L;
    }

    public final void zzh(float f, zzbf zzbfVar, boolean z) throws zzjd {
        this.zze = true;
        this.zzn = this.zza.zzd();
        zzaat zzaatVarZzk = zzk(f, zzbfVar, z);
        zzlw zzlwVar = this.zzg;
        long jMax = zzlwVar.zzb;
        long j = zzlwVar.zze;
        if (j != -9223372036854775807L && jMax >= j) {
            jMax = Math.max(0L, j - 1);
        }
        long jZzl = zzl(zzaatVarZzk, jMax, false);
        long j2 = this.zzp;
        zzlw zzlwVar2 = this.zzg;
        this.zzp = j2 + (zzlwVar2.zzb - jZzl);
        this.zzg = zzlwVar2.zza(jZzl);
    }

    public final void zzi(long j) {
        zzgsj.zzi(zzw());
        if (this.zze) {
            this.zza.zzg(j - this.zzp);
        }
    }

    public final void zzj(zzlt zzltVar) {
        zzgsj.zzi(zzw());
        this.zza.zzm(zzltVar);
    }

    public final zzaat zzk(float f, zzbf zzbfVar, boolean z) throws zzjd {
        zzyw zzywVar = this.zzn;
        zzwt zzwtVar = this.zzg.zza;
        zzaas zzaasVar = this.zzk;
        zzmv[] zzmvVarArr = this.zzj;
        zzaat zzaatVarZzq = zzaasVar.zzq(zzmvVarArr, zzywVar, zzwtVar, zzbfVar);
        for (int i = 0; i < zzaatVarZzq.zza; i++) {
            boolean z2 = true;
            if (zzaatVarZzq.zza(i)) {
                if (zzaatVarZzq.zzc[i] == null) {
                    zzmvVarArr[i].zza();
                    z2 = false;
                }
                zzgsj.zzi(z2);
            } else {
                zzgsj.zzi(zzaatVarZzq.zzc[i] == null);
            }
        }
        for (zzaal zzaalVar : zzaatVarZzq.zzc) {
        }
        return zzaatVarZzq;
    }

    public final long zzl(zzaat zzaatVar, long j, boolean z) {
        return zzm(zzaatVar, j, false, new boolean[2]);
    }

    public final long zzm(zzaat zzaatVar, long j, boolean z, boolean[] zArr) {
        zzmv[] zzmvVarArr;
        int i = 0;
        while (true) {
            boolean z2 = true;
            if (i >= zzaatVar.zza) {
                break;
            }
            boolean[] zArr2 = this.zzi;
            if (z || !zzaatVar.zzb(this.zzo, i)) {
                z2 = false;
            }
            zArr2[i] = z2;
            i++;
        }
        int i2 = 0;
        while (true) {
            zzmvVarArr = this.zzj;
            if (i2 >= 2) {
                break;
            }
            zzmvVarArr[i2].zza();
            i2++;
        }
        zzv();
        this.zzo = zzaatVar;
        zzu();
        zzwr zzwrVar = this.zza;
        zzaal[] zzaalVarArr = zzaatVar.zzc;
        boolean[] zArr3 = this.zzi;
        zzyl[] zzylVarArr = this.zzc;
        long jZze = zzwrVar.zze(zzaalVarArr, zArr3, zzylVarArr, zArr, j);
        for (int i3 = 0; i3 < 2; i3++) {
            zzmvVarArr[i3].zza();
        }
        this.zzf = false;
        for (int i4 = 0; i4 < 2; i4++) {
            if (zzylVarArr[i4] != null) {
                zzgsj.zzi(zzaatVar.zza(i4));
                zzmvVarArr[i4].zza();
                this.zzf = true;
            } else {
                zzgsj.zzi(zzaalVarArr[i4] == null);
            }
        }
        return jZze;
    }

    public final void zzn() {
        zzv();
        zzwr zzwrVar = this.zza;
        try {
            boolean z = zzwrVar instanceof zzvx;
            zzmk zzmkVar = this.zzl;
            if (z) {
                zzmkVar.zzf(((zzvx) zzwrVar).zza);
            } else {
                zzmkVar.zzf(zzwrVar);
            }
        } catch (RuntimeException e) {
            zzef.zzf("MediaPeriodHolder", "Period release failed.", e);
        }
    }

    public final void zzo(zzlv zzlvVar) {
        if (zzlvVar == this.zzm) {
            return;
        }
        zzv();
        this.zzm = zzlvVar;
        zzu();
    }

    public final zzlv zzp() {
        return this.zzm;
    }

    public final zzyw zzq() {
        return this.zzn;
    }

    public final zzaat zzr() {
        return this.zzo;
    }

    public final void zzs() {
        zzwr zzwrVar = this.zza;
        if (zzwrVar instanceof zzvx) {
            long j = this.zzg.zzd;
            if (j == -9223372036854775807L) {
                j = Long.MIN_VALUE;
            }
            ((zzvx) zzwrVar).zza(0L, j);
        }
    }

    public final void zzt(zzwq zzwqVar, long j) {
        this.zzd = true;
        this.zza.zzb(zzwqVar, j);
    }
}
