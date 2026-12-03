package com.google.android.gms.internal.ads;

import android.content.Context;
import com.google.common.util.concurrent.ListenableFuture;
import java.io.InputStreamReader;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.TimeoutException;
import java.util.regex.Pattern;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzeep implements zzefv {
    private static final Pattern zzh = Pattern.compile("Received error HTTP response code: (.*)");
    private final zzedq zza;
    private final zzhbf zzb;
    private final zzfkd zzc;
    private final ScheduledExecutorService zzd;
    private final zzeii zze;
    private final zzfpj zzf;
    private final Context zzg;

    zzeep(Context context, zzfkd zzfkdVar, zzedq zzedqVar, zzhbf zzhbfVar, ScheduledExecutorService scheduledExecutorService, zzeii zzeiiVar, zzfpj zzfpjVar) {
        this.zzg = context;
        this.zzc = zzfkdVar;
        this.zza = zzedqVar;
        this.zzb = zzhbfVar;
        this.zzd = scheduledExecutorService;
        this.zze = zzeiiVar;
        this.zzf = zzfpjVar;
    }

    @Override // com.google.android.gms.internal.ads.zzefv
    public final ListenableFuture zza(zzcai zzcaiVar) {
        Context context = this.zzg;
        ListenableFuture listenableFutureZza = this.zza.zza(zzcaiVar);
        zzfoz zzfozVarZzn = zzfoz.zzn(context, 11);
        zzfpi.zzb(listenableFutureZza, zzfozVarZzn);
        ListenableFuture listenableFutureZzj = zzhav.zzj(listenableFutureZza, new zzhad() { // from class: com.google.android.gms.internal.ads.zzeeo
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) {
                return this.zza.zzb((zzefx) obj);
            }
        }, this.zzb);
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgC)).booleanValue()) {
            listenableFutureZzj = zzhav.zzh(zzhav.zzi(listenableFutureZzj, ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgD)).intValue(), TimeUnit.SECONDS, this.zzd), TimeoutException.class, zzeen.zza, zzcew.zzh);
        }
        zzfpi.zzd(listenableFutureZzj, this.zzf, zzfozVarZzn);
        zzhav.zzr(listenableFutureZzj, new zzeem(this), zzcew.zzh);
        return listenableFutureZzj;
    }

    final /* synthetic */ ListenableFuture zzb(zzefx zzefxVar) {
        return zzhav.zza(new zzfjv(new zzfjs(this.zzc), zzfju.zza(new InputStreamReader(zzefxVar.zza()), zzefxVar.zzb().zzm)));
    }

    final /* synthetic */ zzeii zzc() {
        return this.zze;
    }
}
