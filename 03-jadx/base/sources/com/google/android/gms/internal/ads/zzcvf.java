package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcvf implements zzilu {
    private final zzimd zza;

    private zzcvf(zzcux zzcuxVar, zzimd zzimdVar) {
        this.zza = zzimdVar;
    }

    public static zzcvf zza(zzcux zzcuxVar, zzimd zzimdVar) {
        return new zzcvf(zzcuxVar, zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        zzgvw zzgvwVarZzi = ((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzoa)).booleanValue() ? zzgvw.zzi(new zzdjv(((zzcwj) this.zza).zzb(), zzcew.zza)) : zzgvw.zzh();
        zzimc.zzb(zzgvwVarZzi);
        return zzgvwVarZzi;
    }
}
