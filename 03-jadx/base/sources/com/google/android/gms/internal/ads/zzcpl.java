package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcpl implements zzilu {
    private final zzcpk zza;

    private zzcpl(zzcpk zzcpkVar) {
        this.zza = zzcpkVar;
    }

    public static zzcpl zzc(zzcpk zzcpkVar) {
        return new zzcpl(zzcpkVar);
    }

    public static com.google.android.gms.ads.internal.zza zzd(zzcpk zzcpkVar) {
        return new com.google.android.gms.ads.internal.zza(new zzchp(), new zzcgk());
    }

    public final com.google.android.gms.ads.internal.zza zza() {
        return zzd(this.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* synthetic */ Object zzb() {
        return zzd(this.zza);
    }
}
