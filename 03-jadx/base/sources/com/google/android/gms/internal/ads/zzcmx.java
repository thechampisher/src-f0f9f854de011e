package com.google.android.gms.internal.ads;

import android.content.Context;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcmx implements zzilu {
    private final zzcmq zza;

    private zzcmx(zzcmq zzcmqVar) {
        this.zza = zzcmqVar;
    }

    public static zzcmx zzc(zzcmq zzcmqVar) {
        return new zzcmx(zzcmqVar);
    }

    public static Context zzd(zzcmq zzcmqVar) {
        Context contextZza = zzcmqVar.zza();
        zzimc.zzb(contextZza);
        return contextZza;
    }

    public final Context zza() {
        return zzd(this.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* synthetic */ Object zzb() {
        return zzd(this.zza);
    }
}
