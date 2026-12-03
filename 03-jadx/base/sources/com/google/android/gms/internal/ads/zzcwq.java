package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcwq {
    private final zzdex zza;
    private final zzdhc zzb;

    public zzcwq(zzdex zzdexVar, zzdhc zzdhcVar) {
        this.zza = zzdexVar;
        this.zzb = zzdhcVar;
    }

    public final zzdex zza() {
        return this.zza;
    }

    final zzdjv zzb() {
        zzdhc zzdhcVar = this.zzb;
        return zzdhcVar != null ? new zzdjv(zzdhcVar, zzcew.zzh) : new zzdjv(new zzcwp(this), zzcew.zzh);
    }

    final zzdhc zzc() {
        return this.zzb;
    }
}
