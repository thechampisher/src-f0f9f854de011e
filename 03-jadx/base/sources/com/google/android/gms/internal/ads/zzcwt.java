package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcwt implements zzilu {
    private final zzcwq zza;

    private zzcwt(zzcwq zzcwqVar) {
        this.zza = zzcwqVar;
    }

    public static zzcwt zzc(zzcwq zzcwqVar) {
        return new zzcwt(zzcwqVar);
    }

    public static zzdex zzd(zzcwq zzcwqVar) {
        return zzcwqVar.zza();
    }

    public final zzdex zza() {
        return zzd(this.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* synthetic */ Object zzb() {
        return zzd(this.zza);
    }
}
