package com.google.android.gms.internal.ads;

import android.content.Context;
import java.util.Random;
import java.util.concurrent.ExecutorService;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzgei implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;
    private final zzimd zzc;
    private final zzimd zzd;
    private final zzimd zze;

    private zzgei(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4, zzimd zzimdVar5) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar2;
        this.zzc = zzimdVar3;
        this.zzd = zzimdVar4;
        this.zze = zzimdVar5;
    }

    public static zzgei zza(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4, zzimd zzimdVar5) {
        return new zzgei(zzimdVar, zzimdVar2, zzimdVar3, zzimdVar4, zzimdVar5);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* synthetic */ Object zzb() {
        Context context = (Context) this.zza.zzb();
        zzgdl zzgdlVar = (zzgdl) this.zzb.zzb();
        ExecutorService executorService = (ExecutorService) this.zzc.zzb();
        zzgde zzgdeVar = (zzgde) this.zzd.zzb();
        zzgcf zzgcfVar = (zzgcf) this.zze.zzb();
        return new zzgeq(context, zzgdlVar, executorService, zzgdeVar, new Random(), zzgcfVar.zzg().zza(), zzgcfVar.zzg().zzc(), zzgcfVar.zzg().zzd(), zzgcfVar.zzg().zzb(), zzgcfVar.zzd(), zzgcfVar.zzG() - 1);
    }
}
