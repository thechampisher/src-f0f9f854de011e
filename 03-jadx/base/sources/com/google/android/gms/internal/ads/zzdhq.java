package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdhq implements zzilu {
    private final zzimd zza;

    private zzdhq(zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzdhq zza(zzimd zzimdVar) {
        return new zzdhq(zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return new zzdhp(((zzimg) this.zza).zzb());
    }
}
