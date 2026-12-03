package com.google.android.gms.internal.ads;

import android.content.Context;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzexr implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;

    private zzexr(zzimd zzimdVar, zzimd zzimdVar2) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar2;
    }

    public static zzexr zza(zzimd zzimdVar, zzimd zzimdVar2) {
        return new zzexr(zzimdVar, zzimdVar2);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0036  */
    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        zzgvw zzgvwVarZzh;
        zzeyp zzeypVarZzb = ((zzeyr) this.zza).zzb();
        Context contextZza = ((zzcmx) this.zzb).zza();
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzmL)).booleanValue()) {
            com.google.android.gms.ads.internal.zzt.zzc();
            if (com.google.android.gms.ads.internal.util.zzs.zzE(contextZza)) {
                zzgvwVarZzh = zzgvw.zzi(zzeypVarZzb);
            } else {
                zzgvwVarZzh = zzgvw.zzh();
            }
        } else {
            zzgvwVarZzh = zzgvw.zzh();
        }
        zzimc.zzb(zzgvwVarZzh);
        return zzgvwVarZzh;
    }
}
