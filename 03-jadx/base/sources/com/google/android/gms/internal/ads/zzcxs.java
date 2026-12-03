package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcxs implements zzilu {
    private final zzcxo zza;

    private zzcxs(zzcxo zzcxoVar) {
        this.zza = zzcxoVar;
    }

    public static zzcxs zzc(zzcxo zzcxoVar) {
        return new zzcxs(zzcxoVar);
    }

    public static zzfjv zzd(zzcxo zzcxoVar) {
        zzfjv zzfjvVarZza = zzcxoVar.zza();
        zzimc.zzb(zzfjvVarZza);
        return zzfjvVarZza;
    }

    public final zzfjv zza() {
        return zzd(this.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* synthetic */ Object zzb() {
        return zzd(this.zza);
    }
}
