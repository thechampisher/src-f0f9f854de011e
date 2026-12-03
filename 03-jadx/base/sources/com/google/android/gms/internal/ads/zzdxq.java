package com.google.android.gms.internal.ads;

import android.content.Context;
import java.util.Collections;
import java.util.Map;
import java.util.Set;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdxq implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;
    private final zzimd zzc;

    private zzdxq(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar2;
        this.zzc = zzimdVar4;
    }

    public static zzdxq zza(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4) {
        return new zzdxq(zzimdVar, zzimdVar2, zzimdVar3, zzimdVar4);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        Set setSingleton;
        final String strZza = ((zzfdz) this.zza).zza();
        Context contextZza = ((zzcmx) this.zzb).zza();
        zzhbf zzhbfVarZzc = zzfnf.zzc();
        Map mapZzb = ((zzily) this.zzc).zzb();
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzge)).booleanValue()) {
            zzbgu zzbguVar = new zzbgu(new zzbgz(contextZza));
            zzbguVar.zzb(new zzbgt() { // from class: com.google.android.gms.internal.ads.zzdxr
                @Override // com.google.android.gms.internal.ads.zzbgt
                public final /* synthetic */ void zza(zzbha.zzt.zza zzaVar) {
                    zzaVar.zzh(strZza);
                }
            });
            setSingleton = Collections.singleton(new zzdjv(new zzdxt(zzbguVar, mapZzb), zzhbfVarZzc));
        } else {
            setSingleton = Collections.EMPTY_SET;
        }
        zzimc.zzb(setSingleton);
        return setSingleton;
    }
}
