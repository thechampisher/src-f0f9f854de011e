package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;
import java.util.Arrays;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfee implements zzfbp {
    private final zzcei zza;
    private final boolean zzb;
    private final ScheduledExecutorService zzc;
    private final zzhbf zzd;
    private final int zze;

    zzfee(zzcei zzceiVar, boolean z, zzcdy zzcdyVar, zzhbf zzhbfVar, String str, ScheduledExecutorService scheduledExecutorService, int i) {
        this.zza = zzceiVar;
        this.zzb = z;
        this.zzd = zzhbfVar;
        this.zzc = scheduledExecutorService;
        this.zze = i;
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final ListenableFuture zza() {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzhX)).booleanValue() && this.zzb) {
            return zzhav.zza(new zzfef(null));
        }
        if (!Arrays.asList(((String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzhZ)).split(",")).contains(String.valueOf(this.zze))) {
            return zzhav.zza(new zzfef(null));
        }
        ListenableFuture listenableFutureZza = zzhav.zza(null);
        zzhbf zzhbfVar = this.zzd;
        return zzhav.zzg(zzhav.zzi(zzhav.zzk(listenableFutureZza, zzfed.zza, zzhbfVar), ((Long) zzbkk.zzb.zze()).longValue(), TimeUnit.MILLISECONDS, this.zzc), Exception.class, new zzgsa() { // from class: com.google.android.gms.internal.ads.zzfec
            @Override // com.google.android.gms.internal.ads.zzgsa
            public final /* synthetic */ Object apply(Object obj) {
                return this.zza.zzc((Exception) obj);
            }
        }, zzhbfVar);
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final int zzb() {
        return 50;
    }

    final /* synthetic */ zzfef zzc(Exception exc) {
        this.zza.zzg(exc, "TrustlessTokenSignal");
        return new zzfef(null);
    }
}
