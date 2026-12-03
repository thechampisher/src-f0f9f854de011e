package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcxp implements zzilu {
    private final zzcxo zza;

    private zzcxp(zzcxo zzcxoVar) {
        this.zza = zzcxoVar;
    }

    public static zzcxp zzc(zzcxo zzcxoVar) {
        return new zzcxp(zzcxoVar);
    }

    public static zzfjk zzd(zzcxo zzcxoVar) {
        zzfjk zzfjkVarZzb = zzcxoVar.zzb();
        zzimc.zzb(zzfjkVarZzb);
        return zzfjkVarZzb;
    }

    public final zzfjk zza() {
        return zzd(this.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* synthetic */ Object zzb() {
        return zzd(this.zza);
    }
}
