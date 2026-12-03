package com.google.android.gms.internal.ads;

import android.os.Binder;
import android.os.Bundle;
import com.google.common.util.concurrent.ListenableFuture;
import java.io.InputStream;
import java.util.concurrent.Callable;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzeek {
    private final ScheduledExecutorService zza;
    private final zzhbf zzb;
    private final zzhbf zzc;
    private final zzefj zzd;
    private final zzilo zze;

    public zzeek(ScheduledExecutorService scheduledExecutorService, zzhbf zzhbfVar, zzhbf zzhbfVar2, zzefj zzefjVar, zzilo zziloVar) {
        this.zza = scheduledExecutorService;
        this.zzb = zzhbfVar;
        this.zzc = zzhbfVar2;
        this.zzd = zzefjVar;
        this.zze = zziloVar;
    }

    public final ListenableFuture zza(final zzcai zzcaiVar) {
        ListenableFuture listenableFutureSubmit;
        String str = zzcaiVar.zzd;
        com.google.android.gms.ads.internal.zzt.zzc();
        if (com.google.android.gms.ads.internal.util.zzs.zzF(str)) {
            listenableFutureSubmit = zzhav.zzc(new zzefw(1));
        } else {
            listenableFutureSubmit = (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzix)).booleanValue() || ((Boolean) zzbkg.zza.zze()).booleanValue()) ? this.zzc.submit(new Callable() { // from class: com.google.android.gms.internal.ads.zzeeh
                @Override // java.util.concurrent.Callable
                public final /* synthetic */ Object call() {
                    return this.zza.zzc(zzcaiVar);
                }
            }) : this.zzd.zza(zzcaiVar);
        }
        final int callingUid = Binder.getCallingUid();
        return (zzhan) zzhav.zzh((zzhan) zzhav.zzi(zzhan.zzw(listenableFutureSubmit), ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgD)).intValue(), TimeUnit.SECONDS, this.zza), Throwable.class, new zzhad() { // from class: com.google.android.gms.internal.ads.zzeej
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) {
                return this.zza.zzb(zzcaiVar, callingUid, (Throwable) obj);
            }
        }, this.zzb);
    }

    final /* synthetic */ ListenableFuture zzb(final zzcai zzcaiVar, int i, Throwable th) {
        Bundle bundle;
        if (zzcaiVar != null && (bundle = zzcaiVar.zzm) != null) {
            bundle.putBoolean("ls", true);
        }
        return zzhav.zzj(((zzehn) this.zze.zzb()).zzk(zzcaiVar, i), new zzhad() { // from class: com.google.android.gms.internal.ads.zzeei
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) {
                return zzhav.zza(new zzefx((InputStream) obj, zzcaiVar));
            }
        }, this.zzb);
    }

    /* JADX WARN: Multi-variable type inference failed */
    final /* synthetic */ zzefx zzc(zzcai zzcaiVar) {
        return (zzefx) this.zzd.zza(zzcaiVar).get(((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgD)).intValue(), TimeUnit.SECONDS);
    }
}
