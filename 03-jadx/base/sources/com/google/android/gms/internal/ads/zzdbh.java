package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdbh implements zzilu {
    private final zzdbg zza;
    private final zzimd zzb;

    private zzdbh(zzdbg zzdbgVar, zzimd zzimdVar) {
        this.zza = zzdbgVar;
        this.zzb = zzimdVar;
    }

    public static zzdbh zza(zzdbg zzdbgVar, zzimd zzimdVar) {
        return new zzdbh(zzdbgVar, zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* synthetic */ Object zzb() {
        return this.zza.zzg((String) this.zzb.zzb());
    }
}
