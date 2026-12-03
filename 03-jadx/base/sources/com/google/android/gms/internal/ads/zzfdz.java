package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfdz implements zzilu {
    private final zzfdu zza;

    private zzfdz(zzfdu zzfduVar) {
        this.zza = zzfduVar;
    }

    public static zzfdz zzc(zzfdu zzfduVar) {
        return new zzfdz(zzfduVar);
    }

    public static String zzd(zzfdu zzfduVar) {
        String strZze = zzfduVar.zze();
        zzimc.zzb(strZze);
        return strZze;
    }

    public final String zza() {
        return zzd(this.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* synthetic */ Object zzb() {
        return zzd(this.zza);
    }
}
