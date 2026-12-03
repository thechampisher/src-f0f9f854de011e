package com.google.android.gms.internal.ads;

import java.io.File;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzgmv implements zzilu {
    private final zzimd zza;

    private zzgmv(zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzgmv zza(zzimd zzimdVar) {
        return new zzgmv(zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new File(new File((File) this.zza.zzb(), "drgd"), "pmtd");
    }
}
