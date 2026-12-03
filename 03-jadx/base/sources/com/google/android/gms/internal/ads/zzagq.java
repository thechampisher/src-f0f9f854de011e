package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzagq implements zzafi {
    private final long zzb;
    private final zzafi zzc;

    public zzagq(long j, zzafi zzafiVar) {
        this.zzb = j;
        this.zzc = zzafiVar;
    }

    final /* synthetic */ long zza() {
        return this.zzb;
    }

    @Override // com.google.android.gms.internal.ads.zzafi
    public final zzags zzu(int i, int i2) {
        return this.zzc.zzu(i, i2);
    }

    @Override // com.google.android.gms.internal.ads.zzafi
    public final void zzv() {
        this.zzc.zzv();
    }

    @Override // com.google.android.gms.internal.ads.zzafi
    public final void zzw(zzagj zzagjVar) {
        this.zzc.zzw(new zzagp(this, zzagjVar, zzagjVar));
    }
}
