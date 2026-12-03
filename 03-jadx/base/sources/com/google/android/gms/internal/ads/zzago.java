package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzago extends zzaft {
    private final long zza;

    public zzago(zzafg zzafgVar, long j) {
        super(zzafgVar);
        zzgsj.zza(zzafgVar.zzn() >= j);
        this.zza = j;
    }

    @Override // com.google.android.gms.internal.ads.zzaft, com.google.android.gms.internal.ads.zzafg
    public final long zzm() {
        return super.zzm() - this.zza;
    }

    @Override // com.google.android.gms.internal.ads.zzaft, com.google.android.gms.internal.ads.zzafg
    public final long zzn() {
        return super.zzn() - this.zza;
    }

    @Override // com.google.android.gms.internal.ads.zzaft, com.google.android.gms.internal.ads.zzafg
    public final long zzo() {
        return super.zzo() - this.zza;
    }
}
