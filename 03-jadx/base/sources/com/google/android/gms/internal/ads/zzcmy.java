package com.google.android.gms.internal.ads;

import java.lang.ref.WeakReference;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcmy implements zzilu {
    private final zzcmq zza;

    private zzcmy(zzcmq zzcmqVar) {
        this.zza = zzcmqVar;
    }

    public static zzcmy zzc(zzcmq zzcmqVar) {
        return new zzcmy(zzcmqVar);
    }

    public static WeakReference zzd(zzcmq zzcmqVar) {
        WeakReference weakReferenceZzc = zzcmqVar.zzc();
        zzimc.zzb(weakReferenceZzc);
        return weakReferenceZzc;
    }

    public final WeakReference zza() {
        return zzd(this.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* synthetic */ Object zzb() {
        return zzd(this.zza);
    }
}
