package com.google.android.gms.internal.ads;

import android.view.View;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcuz implements zzilu {
    private final zzcux zza;

    private zzcuz(zzcux zzcuxVar) {
        this.zza = zzcuxVar;
    }

    public static zzcuz zzc(zzcux zzcuxVar) {
        return new zzcuz(zzcuxVar);
    }

    public static View zzd(zzcux zzcuxVar) {
        View viewZzb = zzcuxVar.zzb();
        zzimc.zzb(viewZzb);
        return viewZzb;
    }

    public final View zza() {
        return zzd(this.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* synthetic */ Object zzb() {
        return zzd(this.zza);
    }
}
