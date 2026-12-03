package com.google.android.gms.internal.ads;

import android.content.Context;
import com.google.android.gms.appset.AppSet;
import com.google.android.gms.appset.AppSetIdClient;
import com.google.android.gms.appset.AppSetIdInfo;
import com.google.android.gms.tasks.Task;
import com.google.common.util.concurrent.ListenableFuture;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzevc implements zzfbp {
    final zzcei zza;
    AppSetIdClient zzb;
    private final ScheduledExecutorService zzc;
    private final zzhbf zzd;
    private final Context zze;

    zzevc(Context context, zzcei zzceiVar, ScheduledExecutorService scheduledExecutorService, zzhbf zzhbfVar) {
        if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzdT)).booleanValue()) {
            this.zzb = AppSet.getClient(context);
        }
        this.zze = context;
        this.zza = zzceiVar;
        this.zzc = scheduledExecutorService;
        this.zzd = zzhbfVar;
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final ListenableFuture zza() {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzdP)).booleanValue()) {
            if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzdU)).booleanValue()) {
                if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzdQ)).booleanValue()) {
                    return zzhav.zzk(zzgbt.zza(this.zzb.getAppSetIdInfo(), null), zzevb.zza, zzcew.zzh);
                }
                Task<AppSetIdInfo> taskZzb = ((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzdT)).booleanValue() ? zzfli.zzb(this.zze) : this.zzb.getAppSetIdInfo();
                if (taskZzb == null) {
                    return zzhav.zza(new zzevd(null, -1));
                }
                ListenableFuture listenableFutureZzj = zzhav.zzj(zzgbt.zza(taskZzb, null), zzeuz.zza, zzcew.zzh);
                if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzdR)).booleanValue()) {
                    listenableFutureZzj = zzhav.zzi(listenableFutureZzj, ((Long) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzdS)).longValue(), TimeUnit.MILLISECONDS, this.zzc);
                }
                return zzhav.zzg(listenableFutureZzj, Exception.class, new zzgsa() { // from class: com.google.android.gms.internal.ads.zzeva
                    @Override // com.google.android.gms.internal.ads.zzgsa
                    public final /* synthetic */ Object apply(Object obj) {
                        this.zza.zza.zzg((Exception) obj, "AppSetIdInfoSignal");
                        return new zzevd(null, -1);
                    }
                }, this.zzd);
            }
        }
        return zzhav.zza(new zzevd(null, -1));
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final int zzb() {
        return 11;
    }
}
