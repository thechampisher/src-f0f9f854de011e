package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdbl implements zzilu {
    private final zzimd zza;

    private zzdbl(zzdbg zzdbgVar, zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzdbl zzc(zzdbg zzdbgVar, zzimd zzimdVar) {
        return new zzdbl(zzdbgVar, zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final String zzb() {
        String strZzp = ((zzcyo) this.zza.zzb()).zzp();
        zzimc.zzb(strZzp);
        return strZzp;
    }
}
