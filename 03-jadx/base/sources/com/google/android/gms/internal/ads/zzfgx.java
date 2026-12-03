package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;
import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzfgx {
    private final zzfls zza;
    private final zzdbe zzb;
    private final Executor zzc;
    private zzfgv zzd;

    public zzfgx(zzfls zzflsVar, zzdbe zzdbeVar, Executor executor) {
        this.zza = zzflsVar;
        this.zzb = zzdbeVar;
        this.zzc = executor;
    }

    /* JADX INFO: Access modifiers changed from: private */
    @Deprecated
    /* JADX INFO: renamed from: zze, reason: merged with bridge method [inline-methods] */
    public final zzfmc zzb() {
        zzfkd zzfkdVarZzb = this.zzb.zzb();
        return this.zza.zzd(zzfkdVarZzb.zzd, zzfkdVarZzb.zzg, zzfkdVarZzb.zzk);
    }

    public final ListenableFuture zza() {
        ListenableFuture listenableFutureZza;
        zzfgv zzfgvVar = this.zzd;
        if (zzfgvVar != null) {
            return zzhav.zza(zzfgvVar);
        }
        if (((Boolean) zzbkc.zza.zze()).booleanValue()) {
            zzhan zzhanVarZzw = zzhan.zzw(this.zzb.zza().zze(this.zza.zze()));
            zzfgu zzfguVar = new zzfgu(this);
            Executor executor = this.zzc;
            listenableFutureZza = (zzhan) zzhav.zzg((zzhan) zzhav.zzk(zzhanVarZzw, zzfguVar, executor), zzefw.class, new zzfgt(this), executor);
        } else {
            zzfgv zzfgvVar2 = new zzfgv(null, zzb(), null);
            this.zzd = zzfgvVar2;
            listenableFutureZza = zzhav.zza(zzfgvVar2);
        }
        return zzhav.zzk(listenableFutureZza, zzfgw.zza, this.zzc);
    }

    final /* synthetic */ zzfgv zzc() {
        return this.zzd;
    }

    final /* synthetic */ void zzd(zzfgv zzfgvVar) {
        this.zzd = zzfgvVar;
    }
}
