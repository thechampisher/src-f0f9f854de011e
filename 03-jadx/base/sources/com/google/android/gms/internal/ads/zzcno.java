package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcno implements zzilu {
    private final zzcmq zza;

    private zzcno(zzcmq zzcmqVar) {
        this.zza = zzcmqVar;
    }

    public static zzcno zza(zzcmq zzcmqVar) {
        return new zzcno(zzcmqVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return Long.valueOf(this.zza.zzi());
    }
}
