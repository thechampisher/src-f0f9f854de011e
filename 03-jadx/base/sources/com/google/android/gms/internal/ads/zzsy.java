package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzsy {
    private final zzv zza;
    private final zzv zzb;
    private final int zzc;
    private final int zzd;
    private final zzqt zze;
    private final zzck zzf;

    private zzsy(zzv zzvVar, zzv zzvVar2, int i, int i2, zzqt zzqtVar, zzck zzckVar) {
        this.zza = zzvVar;
        this.zzb = zzvVar2;
        this.zzc = i;
        this.zzd = i2;
        this.zze = zzqtVar;
        this.zzf = zzckVar;
    }

    /* synthetic */ zzsy(zzv zzvVar, zzv zzvVar2, int i, int i2, zzqt zzqtVar, zzck zzckVar, byte[] bArr) {
        this(zzvVar, zzvVar2, i, i2, zzqtVar, zzckVar);
    }

    final /* synthetic */ zzsy zza(zzqt zzqtVar) {
        return new zzsy(this.zza, this.zzb, this.zzc, this.zzd, zzqtVar, this.zzf);
    }

    final /* synthetic */ boolean zzb(zzsy zzsyVar) {
        return zzsyVar.zze.equals(this.zze);
    }

    final /* synthetic */ long zzc(long j) {
        return zzfk.zzr(j, this.zza.zzH);
    }

    final /* synthetic */ long zzd(long j) {
        return zzfk.zzr(j, this.zze.zzb);
    }

    final /* synthetic */ zzrl zze() {
        zzqt zzqtVar = this.zze;
        return new zzrl(zzqtVar.zza, zzqtVar.zzb, zzqtVar.zzc, false, false, zzqtVar.zze);
    }

    final /* synthetic */ boolean zzf() {
        return Objects.equals(this.zza.zzo, "audio/raw");
    }

    final /* synthetic */ zzv zzg() {
        return this.zza;
    }

    final /* synthetic */ zzv zzh() {
        return this.zzb;
    }

    final /* synthetic */ int zzi() {
        return this.zzc;
    }

    final /* synthetic */ int zzj() {
        return this.zzd;
    }

    final /* synthetic */ zzqt zzk() {
        return this.zze;
    }

    final /* synthetic */ zzck zzl() {
        return this.zzf;
    }
}
