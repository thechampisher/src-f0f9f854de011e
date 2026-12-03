package com.google.android.gms.internal.ads;

import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcnn implements zzilu {
    private final zzcmq zza;

    private zzcnn(zzcmq zzcmqVar) {
        this.zza = zzcmqVar;
    }

    public static zzcnn zzc(zzcmq zzcmqVar) {
        return new zzcnn(zzcmqVar);
    }

    public static VersionInfoParcel zzd(zzcmq zzcmqVar) {
        VersionInfoParcel versionInfoParcelZzd = zzcmqVar.zzd();
        zzimc.zzb(versionInfoParcelZzd);
        return versionInfoParcelZzd;
    }

    public final VersionInfoParcel zza() {
        return zzd(this.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* synthetic */ Object zzb() {
        return zzd(this.zza);
    }
}
