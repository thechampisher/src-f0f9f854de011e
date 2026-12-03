package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdpq implements zzilu {
    private final zzdpj zza;

    private zzdpq(zzdpj zzdpjVar) {
        this.zza = zzdpjVar;
    }

    public static zzdpq zzc(zzdpj zzdpjVar) {
        return new zzdpq(zzdpjVar);
    }

    public static zzdoy zzd(zzdpj zzdpjVar) {
        zzdoy zzdoyVarZza = zzdpjVar.zza();
        zzimc.zzb(zzdoyVarZza);
        return zzdoyVarZza;
    }

    public final zzdoy zza() {
        return zzd(this.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* synthetic */ Object zzb() {
        return zzd(this.zza);
    }
}
