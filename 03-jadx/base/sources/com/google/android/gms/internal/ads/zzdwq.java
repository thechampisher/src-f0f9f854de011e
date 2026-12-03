package com.google.android.gms.internal.ads;

import android.content.Context;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdwq implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;
    private final zzimd zzc;
    private final zzimd zzd;
    private final zzimd zze;

    private zzdwq(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4, zzimd zzimdVar5) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar2;
        this.zzc = zzimdVar3;
        this.zzd = zzimdVar4;
        this.zze = zzimdVar5;
    }

    public static zzdwq zza(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4, zzimd zzimdVar5) {
        return new zzdwq(zzimdVar, zzimdVar2, zzimdVar3, zzimdVar4, zzimdVar5);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        Context contextZza = ((zzcmx) this.zza).zza();
        final String strZzb = ((zzeed) this.zzb).zzb();
        VersionInfoParcel versionInfoParcelZza = ((zzcnn) this.zzc).zza();
        final zzbha.zza.EnumC0105zza enumC0105zza = (zzbha.zza.EnumC0105zza) this.zzd.zzb();
        final String str = (String) this.zze.zzb();
        zzbgu zzbguVar = new zzbgu(new zzbgz(contextZza));
        zzbha.zzar.zza zzaVarZzs = zzbha.zzar.zzs();
        zzaVarZzs.zzc(versionInfoParcelZza.buddyApkVersion);
        zzaVarZzs.zzg(versionInfoParcelZza.clientJarVersion);
        zzaVarZzs.zzk(true != versionInfoParcelZza.isClientJar ? 2 : 0);
        final zzbha.zzar zzarVarZzbu = zzaVarZzs.zzbu();
        zzbguVar.zzb(new zzbgt() { // from class: com.google.android.gms.internal.ads.zzdwp
            @Override // com.google.android.gms.internal.ads.zzbgt
            public final /* synthetic */ void zza(zzbha.zzt.zza zzaVar) {
                zzbha.zza.zzb zzbVarZzcc = zzaVar.zzY().zzcc();
                zzbVarZzcc.zzc(enumC0105zza);
                zzaVar.zzaa(zzbVarZzcc);
                zzbha.zzm.zza zzaVarZzcc = zzaVar.zzG().zzcc();
                zzaVarZzcc.zzd(strZzb);
                zzaVarZzcc.zzs(zzarVarZzbu);
                zzaVar.zzI(zzaVarZzcc);
                zzaVar.zzh(str);
            }
        });
        return zzbguVar;
    }
}
