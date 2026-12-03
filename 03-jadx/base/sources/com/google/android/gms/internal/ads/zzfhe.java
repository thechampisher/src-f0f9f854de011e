package com.google.android.gms.internal.ads;

import android.content.Context;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfhe implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;
    private final zzimd zzc;

    private zzfhe(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar2;
        this.zzc = zzimdVar3;
    }

    public static zzfhe zzc(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3) {
        return new zzfhe(zzimdVar, zzimdVar2, zzimdVar3);
    }

    /* JADX WARN: Code duplicated, block: B:17:0x00a6  */
    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final zzfhb zzb() {
        zzfhb zzfgrVar;
        Context context = (Context) this.zza.zzb();
        zzflo zzfloVar = (zzflo) this.zzb.zzb();
        zzfmg zzfmgVar = (zzfmg) this.zzc.zzb();
        zzced zzcedVarZzi = ((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzhm)).booleanValue() ? com.google.android.gms.ads.internal.zzt.zzh().zzo().zzi() : com.google.android.gms.ads.internal.zzt.zzh().zzo().zzj();
        boolean z = false;
        if (zzcedVarZzi != null && zzcedVarZzi.zzi()) {
            z = true;
        }
        if (((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzho)).intValue() > 0) {
            if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzhl)).booleanValue() || z) {
                zzfmf zzfmfVarZza = zzfmgVar.zza(zzflw.Rewarded, context, zzfloVar, new zzfge(new zzfgd()));
                zzfgs zzfgsVar = new zzfgs(new zzfgr());
                zzfls zzflsVar = zzfmfVarZza.zza;
                zzhbf zzhbfVar = zzcew.zza;
                zzfgrVar = new zzfgi(zzfgsVar, new zzfgo(zzflsVar, zzhbfVar), zzfmfVarZza.zzb, zzflsVar.zze().zzf, zzhbfVar);
            } else {
                zzfgrVar = new zzfgr();
            }
        } else {
            zzfgrVar = new zzfgr();
        }
        return zzfgrVar;
    }
}
