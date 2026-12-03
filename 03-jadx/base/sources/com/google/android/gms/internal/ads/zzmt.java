package com.google.android.gms.internal.ads;

import java.io.IOException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public interface zzmt extends zzmo {
    String zzU();

    default long zzV(long j, long j2) {
        if (zze() == 1) {
            return (zzaa() || zzab()) ? 1000000L : 10000L;
        }
        return 10000L;
    }

    default boolean zzW(long j) {
        return false;
    }

    default void zzX(float f, float f2) throws zzjd {
    }

    default void zzY() {
    }

    void zzZ(long j, long j2) throws zzjd;

    int zza();

    boolean zzaa();

    boolean zzab();

    zzmv zzb();

    void zzc(int i, zzpy zzpyVar, zzdo zzdoVar);

    void zzcT() throws zzjd;

    void zzcU(zzv[] zzvVarArr, zzyl zzylVar, long j, long j2, zzwt zzwtVar) throws zzjd;

    zzyl zzcV();

    boolean zzcW();

    zzlu zzd();

    int zze();

    void zzf(zzmw zzmwVar, zzv[] zzvVarArr, zzyl zzylVar, long j, boolean z, boolean z2, long j2, long j3, zzwt zzwtVar) throws zzjd;

    long zzk();

    void zzl();

    boolean zzm();

    void zzn() throws IOException;

    void zzo(zzbf zzbfVar);

    void zzp(long j, boolean z) throws zzjd;

    void zzq();

    void zzr();

    void zzs();

    default void zzt() {
    }
}
