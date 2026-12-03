package com.google.android.gms.internal.ads;

import java.math.BigInteger;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzalx implements zzagj {
    final /* synthetic */ zzaly zza;

    /* synthetic */ zzalx(zzaly zzalyVar, byte[] bArr) {
        Objects.requireNonNull(zzalyVar);
        this.zza = zzalyVar;
    }

    @Override // com.google.android.gms.internal.ads.zzagj
    public final long zza() {
        zzaly zzalyVar = this.zza;
        return zzalyVar.zzf().zzh(zzalyVar.zzg());
    }

    @Override // com.google.android.gms.internal.ads.zzagj
    public final boolean zzb() {
        return true;
    }

    @Override // com.google.android.gms.internal.ads.zzagj
    public final zzagh zzc(long j) {
        zzaly zzalyVar = this.zza;
        long jZzd = zzalyVar.zzd() + BigInteger.valueOf(zzalyVar.zzf().zzi(j)).multiply(BigInteger.valueOf(zzalyVar.zze() - zzalyVar.zzd())).divide(BigInteger.valueOf(zzalyVar.zzg())).longValue();
        String str = zzfk.zza;
        zzagk zzagkVar = new zzagk(j, Math.max(zzalyVar.zzd(), Math.min(jZzd - 30000, zzalyVar.zze() - 1)));
        return new zzagh(zzagkVar, zzagkVar);
    }
}
