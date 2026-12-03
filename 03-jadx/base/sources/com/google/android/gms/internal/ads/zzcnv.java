package com.google.android.gms.internal.ads;

import android.content.Context;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcnv implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;

    private zzcnv(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar2;
    }

    public static zzcnv zzc(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3) {
        return new zzcnv(zzimdVar, zzimdVar2, zzimdVar3);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final zzcab zzb() {
        Context contextZza = ((zzcmx) this.zza).zza();
        zzfpm zzfpmVar = (zzfpm) this.zzb.zzb();
        zzhbf zzhbfVarZzc = zzfnf.zzc();
        zzbtn zzbtnVarZza = com.google.android.gms.ads.internal.zzt.zzr().zza(contextZza, VersionInfoParcel.forPackage(), zzfpmVar);
        zzbth zzbthVar = zzbtk.zza;
        zzbtnVarZza.zza("google.afma.request.getAdDictionary", zzbthVar, zzbthVar);
        return new zzcae(contextZza, com.google.android.gms.ads.internal.zzt.zzr().zza(contextZza, VersionInfoParcel.forPackage(), zzfpmVar).zza("google.afma.sdkConstants.getSdkConstants", zzbthVar, zzbthVar), VersionInfoParcel.forPackage(), zzhbfVarZzc);
    }
}
