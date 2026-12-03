package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
abstract class zzahx {
    protected final zzags zza;

    protected zzahx(zzags zzagsVar) {
        this.zza = zzagsVar;
    }

    protected abstract boolean zza(zzes zzesVar) throws zzat;

    protected abstract boolean zzb(zzes zzesVar, long j) throws zzat;

    public final boolean zzf(zzes zzesVar, long j) throws zzat {
        return zza(zzesVar) && zzb(zzesVar, j);
    }
}
