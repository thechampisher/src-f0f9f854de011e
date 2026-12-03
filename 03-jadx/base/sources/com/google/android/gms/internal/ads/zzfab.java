package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfab implements zzfbp {
    private final zzfbp zza;
    private final long zzb;
    private final ScheduledExecutorService zzc;

    public zzfab(zzfbp zzfbpVar, long j, ScheduledExecutorService scheduledExecutorService) {
        this.zza = zzfbpVar;
        this.zzb = j;
        this.zzc = scheduledExecutorService;
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final ListenableFuture zza() {
        ListenableFuture listenableFutureZza = this.zza.zza();
        TimeUnit timeUnit = TimeUnit.MILLISECONDS;
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzde)).booleanValue()) {
            timeUnit = TimeUnit.MICROSECONDS;
        }
        long j = this.zzb;
        if (j > 0) {
            listenableFutureZza = zzhav.zzi(listenableFutureZza, j, timeUnit, this.zzc);
        }
        return zzhav.zzh(listenableFutureZza, Throwable.class, new zzhad() { // from class: com.google.android.gms.internal.ads.zzfaa
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) {
                return this.zza.zzc((Throwable) obj);
            }
        }, zzcew.zzh);
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final int zzb() {
        return this.zza.zzb();
    }

    final /* synthetic */ ListenableFuture zzc(Throwable th) {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzdc)).booleanValue()) {
            zzfbp zzfbpVar = this.zza;
            zzcei zzceiVarZzh = com.google.android.gms.ads.internal.zzt.zzh();
            int iZzb = zzfbpVar.zzb();
            StringBuilder sb = new StringBuilder(String.valueOf(iZzb).length() + 22);
            sb.append("OptionalSignalTimeout:");
            sb.append(iZzb);
            zzceiVarZzh.zzg(th, sb.toString());
        }
        return zzhav.zza(null);
    }
}
