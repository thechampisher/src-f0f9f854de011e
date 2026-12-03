package com.google.android.gms.internal.ads;

import java.io.IOException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzyt implements zzwr, zzwq {
    private final zzwr zza;
    private final long zzb;
    private zzwq zzc;

    public zzyt(zzwr zzwrVar, long j) {
        this.zza = zzwrVar;
        this.zzb = j;
    }

    public final zzwr zza() {
        return this.zza;
    }

    @Override // com.google.android.gms.internal.ads.zzwr
    public final void zzb(zzwq zzwqVar, long j) {
        this.zzc = zzwqVar;
        this.zza.zzb(this, j - this.zzb);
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
        zzyl[] zzylVarArr2 = new zzyl[zzylVarArr.length];
        int i = 0;
        while (true) {
            zzyl zzylVarZza = null;
            if (i >= zzylVarArr.length) {
                break;
            }
            zzys zzysVar = (zzys) zzylVarArr[i];
            if (zzysVar != null) {
                zzylVarZza = zzysVar.zza();
            }
            zzylVarArr2[i] = zzylVarZza;
            i++;
        }
        zzwr zzwrVar = this.zza;
        long j2 = this.zzb;
        long jZze = zzwrVar.zze(zzaalVarArr, zArr, zzylVarArr2, zArr2, j - j2);
        for (int i2 = 0; i2 < zzylVarArr.length; i2++) {
            zzyl zzylVar = zzylVarArr2[i2];
            if (zzylVar == null) {
                zzylVarArr[i2] = null;
            } else {
                zzyl zzylVar2 = zzylVarArr[i2];
                if (zzylVar2 == null || ((zzys) zzylVar2).zza() != zzylVar) {
                    zzylVarArr[i2] = new zzys(zzylVar, j2);
                }
            }
        }
        return jZze + j2;
    }

    @Override // com.google.android.gms.internal.ads.zzwr
    public final void zzf(long j, boolean z) {
        this.zza.zzf(j - this.zzb, false);
    }

    @Override // com.google.android.gms.internal.ads.zzwr, com.google.android.gms.internal.ads.zzyn
    public final void zzg(long j) {
        this.zza.zzg(j - this.zzb);
    }

    @Override // com.google.android.gms.internal.ads.zzwr
    public final long zzh() {
        long jZzh = this.zza.zzh();
        if (jZzh == -9223372036854775807L) {
            return -9223372036854775807L;
        }
        return jZzh + this.zzb;
    }

    @Override // com.google.android.gms.internal.ads.zzwr, com.google.android.gms.internal.ads.zzyn
    public final long zzi() {
        long jZzi = this.zza.zzi();
        if (jZzi == Long.MIN_VALUE) {
            return Long.MIN_VALUE;
        }
        return jZzi + this.zzb;
    }

    @Override // com.google.android.gms.internal.ads.zzwr
    public final long zzj(long j) {
        long j2 = this.zzb;
        return this.zza.zzj(j - j2) + j2;
    }

    @Override // com.google.android.gms.internal.ads.zzwr
    public final long zzk(long j, zznb zznbVar) {
        long j2 = this.zzb;
        return this.zza.zzk(j - j2, zznbVar) + j2;
    }

    @Override // com.google.android.gms.internal.ads.zzwr, com.google.android.gms.internal.ads.zzyn
    public final long zzl() {
        long jZzl = this.zza.zzl();
        if (jZzl == Long.MIN_VALUE) {
            return Long.MIN_VALUE;
        }
        return jZzl + this.zzb;
    }

    @Override // com.google.android.gms.internal.ads.zzwr, com.google.android.gms.internal.ads.zzyn
    public final boolean zzm(zzlt zzltVar) {
        long j = zzltVar.zza;
        long j2 = this.zzb;
        zzls zzlsVarZza = zzltVar.zza();
        zzlsVarZza.zza(j - j2);
        return this.zza.zzm(zzlsVarZza.zzd());
    }

    @Override // com.google.android.gms.internal.ads.zzwr, com.google.android.gms.internal.ads.zzyn
    public final boolean zzn() {
        return this.zza.zzn();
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
