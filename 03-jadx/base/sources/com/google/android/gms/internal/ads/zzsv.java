package com.google.android.gms.internal.ads;

import android.os.SystemClock;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzsv implements zzqi {
    final /* synthetic */ zzte zza;
    private final zzqt zzb;

    /* synthetic */ zzsv(zzte zzteVar, zzqt zzqtVar, byte[] bArr) {
        Objects.requireNonNull(zzteVar);
        this.zza = zzteVar;
        this.zzb = zzqtVar;
    }

    @Override // com.google.android.gms.internal.ads.zzqi
    public final void zza(long j) {
        zzte zzteVar = this.zza;
        if (equals(zzteVar.zzI()) && zzteVar.zzJ() != null) {
            zzti zztiVar = ((zzth) zzteVar.zzJ()).zza;
            zztiVar.zzaC(true);
            zztiVar.zzaz().zzd(j);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzqi
    public final void zzb() {
        zzms zzmsVarZzbc;
        zzte zzteVar = this.zza;
        if (equals(zzteVar.zzI()) && zzteVar.zzJ() != null && zzteVar.zzN() && (zzmsVarZzbc = ((zzth) zzteVar.zzJ()).zza.zzbc()) != null) {
            zzmsVarZzbc.zza();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzqi
    public final void zzc() {
        zzte zzteVar = this.zza;
        if (equals(zzteVar.zzI())) {
            zzteVar.zzM(true);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzqi
    public final void zzd() {
        long jZzr;
        zzte zzteVar = this.zza;
        if (equals(zzteVar.zzI()) && zzteVar.zzJ() != null) {
            if (zzteVar.zzK().zzj() != -1) {
                long jZzj = zzteVar.zzK().zzk().zze / zzteVar.zzK().zzj();
                zzqk zzqkVarZzL = zzteVar.zzL();
                zzqkVarZzL.getClass();
                jZzr = zzfk.zzr(jZzj, zzqkVarZzL.zzi());
            } else {
                jZzr = -9223372036854775807L;
            }
            ((zzth) zzteVar.zzJ()).zza.zzaz().zze(zzteVar.zzK().zzk().zze, zzfk.zzp(jZzr), SystemClock.elapsedRealtime() - zzteVar.zzO());
        }
    }

    @Override // com.google.android.gms.internal.ads.zzqi
    public final void zze() {
        zzte.zza.getAndDecrement();
        zzte zzteVar = this.zza;
        if (zzteVar.zzJ() != null) {
            zzqt zzqtVar = this.zzb;
            ((zzth) zzteVar.zzJ()).zza.zzaz().zzl(new zzrl(zzqtVar.zza, zzqtVar.zzb, zzqtVar.zzc, false, false, zzqtVar.zze));
        }
    }
}
