package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzaep {
    public static final zzaep zza = new zzaep(-3, -9223372036854775807L, -1);
    private final int zzb;
    private final long zzc;
    private final long zzd;

    private zzaep(int i, long j, long j2) {
        this.zzb = i;
        this.zzc = j;
        this.zzd = j2;
    }

    public static zzaep zza(long j, long j2) {
        return new zzaep(-1, j, j2);
    }

    public static zzaep zzb(long j, long j2) {
        return new zzaep(-2, j, j2);
    }

    public static zzaep zzc(long j) {
        return new zzaep(0, -9223372036854775807L, j);
    }

    final /* synthetic */ int zzd() {
        return this.zzb;
    }

    final /* synthetic */ long zze() {
        return this.zzc;
    }

    final /* synthetic */ long zzf() {
        return this.zzd;
    }
}
