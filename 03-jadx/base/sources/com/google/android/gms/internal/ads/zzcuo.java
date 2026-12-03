package com.google.android.gms.internal.ads;

import android.view.ViewGroup;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcuo implements zzilu {
    private final zzcun zza;

    private zzcuo(zzcun zzcunVar) {
        this.zza = zzcunVar;
    }

    public static zzcuo zzc(zzcun zzcunVar) {
        return new zzcuo(zzcunVar);
    }

    public final ViewGroup zza() {
        return this.zza.zza();
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* synthetic */ Object zzb() {
        return this.zza.zza();
    }
}
