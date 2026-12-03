package com.google.android.gms.internal.ads;

import android.content.Context;
import com.google.common.util.concurrent.ListenableFuture;
import java.util.concurrent.Callable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzedz implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;
    private final zzimd zzc;
    private final zzimd zzd;

    private zzedz(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4, zzimd zzimdVar5) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar2;
        this.zzc = zzimdVar3;
        this.zzd = zzimdVar4;
    }

    public static zzedz zza(zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4, zzimd zzimdVar5) {
        return new zzedz(zzimdVar, zzimdVar2, zzimdVar3, zzimdVar4, zzimdVar5);
    }

    /* JADX WARN: Code duplicated, block: B:6:0x0058  */
    /* JADX WARN: Code duplicated, block: B:8:0x0076  */
    /* JADX WARN: Code duplicated, block: B:9:0x0080  */
    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* synthetic */ Object zzb() {
        ListenableFuture listenableFutureSubmit;
        final zzazz zzazzVar = (zzazz) this.zza.zzb();
        final Context contextZza = ((zzcmx) this.zzb).zza();
        zzfkd zzfkdVarZza = ((zzdbn) this.zzc).zza();
        long jLongValue = ((Long) this.zzd.zzb()).longValue();
        zzhbf zzhbfVarZzc = zzfnf.zzc();
        int iIntValue = ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzdA)).intValue();
        if (iIntValue != -1) {
            if (Integer.toString(iIntValue).equals(com.google.android.gms.ads.nonagon.signalgeneration.zzv.zzb(com.google.android.gms.ads.nonagon.signalgeneration.zzv.zzc(zzfkdVarZza.zzd)))) {
                if (com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis() - jLongValue < ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzdC)).intValue()) {
                    listenableFutureSubmit = zzhbfVarZzc.submit(new Callable() { // from class: com.google.android.gms.internal.ads.zzedu
                        @Override // java.util.concurrent.Callable
                        public final /* synthetic */ Object call() {
                            return zzazzVar.zzb().zzk(contextZza);
                        }
                    });
                } else {
                    listenableFutureSubmit = zzhbfVarZzc.submit(new Callable() { // from class: com.google.android.gms.internal.ads.zzedt
                        @Override // java.util.concurrent.Callable
                        public final /* synthetic */ Object call() {
                            return zzazzVar.zzb().zzl(contextZza);
                        }
                    });
                }
            } else {
                listenableFutureSubmit = zzhbfVarZzc.submit(new Callable() { // from class: com.google.android.gms.internal.ads.zzedt
                    @Override // java.util.concurrent.Callable
                    public final /* synthetic */ Object call() {
                        return zzazzVar.zzb().zzl(contextZza);
                    }
                });
            }
        } else {
            if (com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis() - jLongValue < ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzdC)).intValue()) {
                listenableFutureSubmit = zzhbfVarZzc.submit(new Callable() { // from class: com.google.android.gms.internal.ads.zzedu
                    @Override // java.util.concurrent.Callable
                    public final /* synthetic */ Object call() {
                        return zzazzVar.zzb().zzk(contextZza);
                    }
                });
            } else {
                listenableFutureSubmit = zzhbfVarZzc.submit(new Callable() { // from class: com.google.android.gms.internal.ads.zzedt
                    @Override // java.util.concurrent.Callable
                    public final /* synthetic */ Object call() {
                        return zzazzVar.zzb().zzl(contextZza);
                    }
                });
            }
        }
        zzimc.zzb(listenableFutureSubmit);
        return listenableFutureSubmit;
    }
}
