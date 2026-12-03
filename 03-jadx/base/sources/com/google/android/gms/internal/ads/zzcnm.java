package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcnm implements zzilu {
    private final zzcmq zza;

    private zzcnm(zzcmq zzcmqVar) {
        this.zza = zzcmqVar;
    }

    public static zzcnm zza(zzcmq zzcmqVar) {
        return new zzcnm(zzcmqVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* synthetic */ Object zzb() {
        String strZze = this.zza.zze();
        zzimc.zzb(strZze);
        return strZze;
    }
}
