package com.google.android.gms.internal.ads;

import com.google.android.gms.tasks.Tasks;
import com.google.common.util.concurrent.ListenableFuture;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfcy implements zzfbp {
    private final zzcei zza;
    private final ScheduledExecutorService zzb;
    private final zzhbf zzc;

    zzfcy(String str, zzbfx zzbfxVar, zzcei zzceiVar, ScheduledExecutorService scheduledExecutorService, zzhbf zzhbfVar) {
        this.zza = zzceiVar;
        this.zzb = scheduledExecutorService;
        this.zzc = zzhbfVar;
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final ListenableFuture zza() {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzdP)).booleanValue()) {
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzdU)).booleanValue()) {
                ListenableFuture listenableFutureZza = zzgbt.zza(Tasks.forResult(null), null);
                zzhbf zzhbfVar = this.zzc;
                ListenableFuture listenableFutureZzj = zzhav.zzj(listenableFutureZza, zzfcx.zza, zzhbfVar);
                if (((Boolean) zzbji.zza.zze()).booleanValue()) {
                    listenableFutureZzj = zzhav.zzi(listenableFutureZzj, ((Long) zzbji.zzb.zze()).longValue(), TimeUnit.MILLISECONDS, this.zzb);
                }
                return zzhav.zzg(listenableFutureZzj, Exception.class, new zzgsa() { // from class: com.google.android.gms.internal.ads.zzfcw
                    @Override // com.google.android.gms.internal.ads.zzgsa
                    public final /* synthetic */ Object apply(Object obj) {
                        return this.zza.zzc((Exception) obj);
                    }
                }, zzhbfVar);
            }
        }
        return zzhav.zza(new zzfcz(null, -1));
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final int zzb() {
        return 43;
    }

    final /* synthetic */ zzfcz zzc(Exception exc) {
        this.zza.zzg(exc, "AppSetIdInfoGmscoreSignal");
        return new zzfcz(null, -1);
    }
}
