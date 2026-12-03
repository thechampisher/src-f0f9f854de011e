package com.google.android.gms.ads.nonagon.signalgeneration;

import com.google.android.gms.internal.ads.zzbhv;
import com.google.android.gms.internal.ads.zzcew;
import com.google.android.gms.internal.ads.zzdbb;
import com.google.android.gms.internal.ads.zzdbc;
import com.google.android.gms.internal.ads.zzdks;
import com.google.android.gms.internal.ads.zzfnw;
import com.google.android.gms.internal.ads.zzfoj;
import com.google.android.gms.internal.ads.zzfop;
import com.google.android.gms.internal.ads.zzhav;
import com.google.android.gms.internal.ads.zzilu;
import com.google.android.gms.internal.ads.zzimd;
import java.util.concurrent.TimeUnit;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzay implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;
    private final zzimd zzc;
    private final zzimd zzd;

    private zzay(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar2;
        this.zzc = zzimdVar3;
        this.zzd = zzimdVar4;
    }

    public static zzay zza(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4) {
        return new zzay(zzimdVar, zzimdVar2, zzimdVar3, zzimdVar4);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        zzfop zzfopVar = (zzfop) this.zza.zzb();
        zzba zzbaVarZzb = ((zzbb) this.zzb).zzb();
        zzdbb zzdbbVarZzb = ((zzdbc) this.zzc).zzb();
        zzdks zzdksVar = (zzdks) this.zzd.zzb();
        zzfnw zzfnwVarZzi = zzfopVar.zza(zzfoj.GENERATE_SIGNALS, zzdbbVarZzb.zzb()).zzc(zzbaVarZzb).zzh(((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgD)).intValue(), TimeUnit.SECONDS).zzi();
        zzhav.zzr(zzfnwVarZzi, new zzar(zzdksVar), zzcew.zza);
        return zzfnwVarZzi;
    }
}
