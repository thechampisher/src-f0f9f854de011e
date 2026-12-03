package com.google.android.gms.internal.ads;

import android.content.Context;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdbi implements zzilu {
    private final zzdbg zza;
    private final zzimd zzb;

    private zzdbi(zzdbg zzdbgVar, zzimd zzimdVar) {
        this.zza = zzdbgVar;
        this.zzb = zzimdVar;
    }

    public static zzdbi zza(zzdbg zzdbgVar, zzimd zzimdVar) {
        return new zzdbi(zzdbgVar, zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        Context contextZzf = this.zza.zzf(((zzcmx) this.zzb).zza());
        zzimc.zzb(contextZzf);
        return contextZzf;
    }
}
