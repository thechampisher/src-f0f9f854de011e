package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcva implements zzilu {
    private final zzcux zza;

    private zzcva(zzcux zzcuxVar) {
        this.zza = zzcuxVar;
    }

    public static zzcva zzc(zzcux zzcuxVar) {
        return new zzcva(zzcuxVar);
    }

    public static zzfjl zzd(zzcux zzcuxVar) {
        zzfjl zzfjlVarZzd = zzcuxVar.zzd();
        zzimc.zzb(zzfjlVarZzd);
        return zzfjlVarZzd;
    }

    public final zzfjl zza() {
        return zzd(this.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* synthetic */ Object zzb() {
        return zzd(this.zza);
    }
}
