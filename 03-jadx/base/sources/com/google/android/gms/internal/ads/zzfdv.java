package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfdv implements zzilu {
    private final zzfdu zza;

    private zzfdv(zzfdu zzfduVar) {
        this.zza = zzfduVar;
    }

    public static zzfdv zzc(zzfdu zzfduVar) {
        return new zzfdv(zzfduVar);
    }

    public static String zzd(zzfdu zzfduVar) {
        String strZza = zzfduVar.zza();
        zzimc.zzb(strZza);
        return strZza;
    }

    public final String zza() {
        return zzd(this.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* synthetic */ Object zzb() {
        return zzd(this.zza);
    }
}
