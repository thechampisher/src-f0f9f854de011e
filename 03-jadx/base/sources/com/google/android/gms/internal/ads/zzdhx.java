package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdhx implements zzilu {
    private final zzdhw zza;
    private final zzimd zzb;

    private zzdhx(zzdhw zzdhwVar, zzimd zzimdVar) {
        this.zza = zzdhwVar;
        this.zzb = zzimdVar;
    }

    public static zzdhx zza(zzdhw zzdhwVar, zzimd zzimdVar) {
        return new zzdhx(zzdhwVar, zzimdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        zzdby zzdbyVarZzp = this.zza.zzp(((zzimg) this.zzb).zzb());
        zzimc.zzb(zzdbyVarZzp);
        return zzdbyVarZzp;
    }
}
