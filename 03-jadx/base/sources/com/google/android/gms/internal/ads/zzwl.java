package com.google.android.gms.internal.ads;

import java.io.IOException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzwl implements zzwr, zzwq {
    public final zzwt zza;
    private final long zzb;
    private final zzaaw zzc;
    private zzwv zzd;
    private zzwr zze;
    private zzwq zzf;
    private long zzg = -9223372036854775807L;

    public zzwl(zzwt zzwtVar, zzaaw zzaawVar, long j) {
        this.zza = zzwtVar;
        this.zzc = zzaawVar;
        this.zzb = j;
    }

    private final long zzv(long j) {
        long j2 = this.zzg;
        return j2 != -9223372036854775807L ? j2 : j;
    }

    public final long zza() {
        return this.zzb;
    }

    @Override // com.google.android.gms.internal.ads.zzwr
    public final void zzb(zzwq zzwqVar, long j) {
        this.zzf = zzwqVar;
        zzwr zzwrVar = this.zze;
        if (zzwrVar != null) {
            zzwrVar.zzb(this, zzv(this.zzb));
        }
    }

    @Override // com.google.android.gms.internal.ads.zzwr
    public final void zzc() throws IOException {
        zzwr zzwrVar = this.zze;
        if (zzwrVar != null) {
            zzwrVar.zzc();
            return;
        }
        zzwv zzwvVar = this.zzd;
        if (zzwvVar != null) {
            zzwvVar.zzt();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzwr
    public final zzyw zzd() {
        zzwr zzwrVar = this.zze;
        String str = zzfk.zza;
        return zzwrVar.zzd();
    }

    @Override // com.google.android.gms.internal.ads.zzwr
    public final long zze(zzaal[] zzaalVarArr, boolean[] zArr, zzyl[] zzylVarArr, boolean[] zArr2, long j) {
        long j2 = this.zzg;
        long j3 = (j2 == -9223372036854775807L || j != this.zzb) ? j : j2;
        this.zzg = -9223372036854775807L;
        zzwr zzwrVar = this.zze;
        String str = zzfk.zza;
        return zzwrVar.zze(zzaalVarArr, zArr, zzylVarArr, zArr2, j3);
    }

    @Override // com.google.android.gms.internal.ads.zzwr
    public final void zzf(long j, boolean z) {
        zzwr zzwrVar = this.zze;
        String str = zzfk.zza;
        zzwrVar.zzf(j, false);
    }

    @Override // com.google.android.gms.internal.ads.zzwr, com.google.android.gms.internal.ads.zzyn
    public final void zzg(long j) {
        zzwr zzwrVar = this.zze;
        String str = zzfk.zza;
        zzwrVar.zzg(j);
    }

    @Override // com.google.android.gms.internal.ads.zzwr
    public final long zzh() {
        zzwr zzwrVar = this.zze;
        String str = zzfk.zza;
        return zzwrVar.zzh();
    }

    @Override // com.google.android.gms.internal.ads.zzwr, com.google.android.gms.internal.ads.zzyn
    public final long zzi() {
        zzwr zzwrVar = this.zze;
        String str = zzfk.zza;
        return zzwrVar.zzi();
    }

    @Override // com.google.android.gms.internal.ads.zzwr
    public final long zzj(long j) {
        zzwr zzwrVar = this.zze;
        String str = zzfk.zza;
        return zzwrVar.zzj(j);
    }

    @Override // com.google.android.gms.internal.ads.zzwr
    public final long zzk(long j, zznb zznbVar) {
        zzwr zzwrVar = this.zze;
        String str = zzfk.zza;
        return zzwrVar.zzk(j, zznbVar);
    }

    @Override // com.google.android.gms.internal.ads.zzwr, com.google.android.gms.internal.ads.zzyn
    public final long zzl() {
        zzwr zzwrVar = this.zze;
        String str = zzfk.zza;
        return zzwrVar.zzl();
    }

    @Override // com.google.android.gms.internal.ads.zzwr, com.google.android.gms.internal.ads.zzyn
    public final boolean zzm(zzlt zzltVar) {
        zzwr zzwrVar = this.zze;
        return zzwrVar != null && zzwrVar.zzm(zzltVar);
    }

    @Override // com.google.android.gms.internal.ads.zzwr, com.google.android.gms.internal.ads.zzyn
    public final boolean zzn() {
        zzwr zzwrVar = this.zze;
        return zzwrVar != null && zzwrVar.zzn();
    }

    public final void zzo(long j) {
        this.zzg = j;
    }

    @Override // com.google.android.gms.internal.ads.zzwq
    public final void zzp(zzwr zzwrVar) {
        zzwq zzwqVar = this.zzf;
        String str = zzfk.zza;
        zzwqVar.zzp(this);
    }

    public final long zzq() {
        return this.zzg;
    }

    public final void zzr(zzwv zzwvVar) {
        zzgsj.zzi(this.zzd == null);
        this.zzd = zzwvVar;
    }

    @Override // com.google.android.gms.internal.ads.zzym
    public final /* bridge */ /* synthetic */ void zzs(zzyn zzynVar) {
        zzwq zzwqVar = this.zzf;
        String str = zzfk.zza;
        zzwqVar.zzs(this);
    }

    public final void zzt(zzwt zzwtVar) {
        long jZzv = zzv(this.zzb);
        zzwv zzwvVar = this.zzd;
        zzwvVar.getClass();
        zzwr zzwrVarZzG = zzwvVar.zzG(zzwtVar, this.zzc, jZzv);
        this.zze = zzwrVarZzG;
        if (this.zzf != null) {
            zzwrVarZzG.zzb(this, jZzv);
        }
    }

    public final void zzu() {
        zzwr zzwrVar = this.zze;
        if (zzwrVar != null) {
            zzwv zzwvVar = this.zzd;
            zzwvVar.getClass();
            zzwvVar.zzD(zzwrVar);
        }
    }
}
