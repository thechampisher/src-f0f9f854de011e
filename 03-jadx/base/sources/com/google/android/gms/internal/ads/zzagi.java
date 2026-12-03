package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public class zzagi implements zzagj {
    private final long zza;
    private final zzagh zzb;

    @Override // com.google.android.gms.internal.ads.zzagj
    public final long zza() {
        return this.zza;
    }

    @Override // com.google.android.gms.internal.ads.zzagj
    public final boolean zzb() {
        return false;
    }

    @Override // com.google.android.gms.internal.ads.zzagj
    public final zzagh zzc(long j) {
        return this.zzb;
    }

    public zzagi(long j, long j2) {
        this.zza = j;
        zzagk zzagkVar = j2 == 0 ? zzagk.zza : new zzagk(0L, j2);
        this.zzb = new zzagh(zzagkVar, zzagkVar);
    }
}
