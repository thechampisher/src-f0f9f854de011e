package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdnf implements zzilu {
    private final zzdnc zza;

    private zzdnf(zzdnc zzdncVar) {
        this.zza = zzdncVar;
    }

    public static zzdnf zzc(zzdnc zzdncVar) {
        return new zzdnf(zzdncVar);
    }

    public static zzdpi zzd(zzdnc zzdncVar) {
        zzdpi zzdpiVarZza = zzdncVar.zza();
        zzimc.zzb(zzdpiVarZza);
        return zzdpiVarZza;
    }

    public final zzdpi zza() {
        return zzd(this.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* synthetic */ Object zzb() {
        return zzd(this.zza);
    }
}
