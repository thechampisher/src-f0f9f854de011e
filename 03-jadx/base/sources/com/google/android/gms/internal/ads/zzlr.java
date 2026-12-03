package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public interface zzlr {
    default void zza(zzpy zzpyVar) {
        throw new IllegalStateException("onPrepared not implemented");
    }

    default void zzb(zzlq zzlqVar, zzyw zzywVar, zzaal[] zzaalVarArr) {
        throw new IllegalStateException("onTracksSelected not implemented");
    }

    default void zzc(zzpy zzpyVar) {
        throw new IllegalStateException("onStopped not implemented");
    }

    default void zzd(zzpy zzpyVar) {
        throw new IllegalStateException("onReleased not implemented");
    }

    zzaaw zze(zzpy zzpyVar);

    default long zzf(zzpy zzpyVar) {
        throw new IllegalStateException("getBackBufferDurationUs not implemented");
    }

    default boolean zzg(zzpy zzpyVar) {
        throw new IllegalStateException("retainBackBufferFromKeyframe not implemented");
    }

    default boolean zzh(zzlq zzlqVar) {
        long j = zzlqVar.zzd;
        throw null;
    }

    default boolean zzi(zzlq zzlqVar) {
        zzbf zzbfVar = zzlqVar.zzb;
        throw null;
    }

    default boolean zzj(zzpy zzpyVar, zzbf zzbfVar, zzwt zzwtVar, long j) {
        zzef.zzc("LoadControl", "shouldContinuePreloading needs to be implemented when playlist preloading is enabled");
        return false;
    }
}
