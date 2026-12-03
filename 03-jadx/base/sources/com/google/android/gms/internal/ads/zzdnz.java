package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdnz implements zzilu {
    private final zzdnu zza;

    private zzdnz(zzdnu zzdnuVar) {
        this.zza = zzdnuVar;
    }

    public static zzdnz zzc(zzdnu zzdnuVar) {
        return new zzdnz(zzdnuVar);
    }

    public static zzduc zzd(zzdnu zzdnuVar) {
        zzduc zzducVarZzd = zzdnuVar.zzd();
        zzimc.zzb(zzducVarZzd);
        return zzducVarZzd;
    }

    public final zzduc zza() {
        return zzd(this.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* synthetic */ Object zzb() {
        return zzd(this.zza);
    }
}
