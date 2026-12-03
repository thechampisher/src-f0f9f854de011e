package com.google.android.gms.internal.ads;

import android.content.Context;
import android.view.View;
import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcuu implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;
    private final zzimd zzc;
    private final zzimd zzd;
    private final zzimd zze;
    private final zzimd zzf;
    private final zzimd zzg;
    private final zzimd zzh;
    private final zzimd zzi;
    private final zzimd zzj;

    private zzcuu(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4, zzimd zzimdVar5, zzimd zzimdVar6, zzimd zzimdVar7, zzimd zzimdVar8, zzimd zzimdVar9, zzimd zzimdVar10) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar2;
        this.zzc = zzimdVar3;
        this.zzd = zzimdVar4;
        this.zze = zzimdVar5;
        this.zzf = zzimdVar6;
        this.zzg = zzimdVar7;
        this.zzh = zzimdVar8;
        this.zzi = zzimdVar9;
        this.zzj = zzimdVar10;
    }

    public static zzcuu zzc(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4, zzimd zzimdVar5, zzimd zzimdVar6, zzimd zzimdVar7, zzimd zzimdVar8, zzimd zzimdVar9, zzimd zzimdVar10) {
        return new zzcuu(zzimdVar, zzimdVar2, zzimdVar3, zzimdVar4, zzimdVar5, zzimdVar6, zzimdVar7, zzimdVar8, zzimdVar9, zzimdVar10);
    }

    public static zzcut zzd(zzcwx zzcwxVar, Context context, zzfjl zzfjlVar, View view, zzcjz zzcjzVar, zzcww zzcwwVar, zzdpi zzdpiVar, zzdkf zzdkfVar, zzilo zziloVar, Executor executor) {
        return new zzcut(zzcwxVar, context, zzfjlVar, view, zzcjzVar, zzcwwVar, zzdpiVar, zzdkfVar, zziloVar, executor);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final zzcut zzb() {
        return new zzcut(((zzczf) this.zza).zzb(), (Context) this.zzb.zzb(), ((zzcva) this.zzc).zza(), ((zzcuz) this.zzd).zza(), ((zzcvo) this.zze).zza(), ((zzcvb) this.zzf).zza(), ((zzdnf) this.zzg).zza(), (zzdkf) this.zzh.zzb(), zzilt.zzc(this.zzi), (Executor) this.zzj.zzb());
    }
}
