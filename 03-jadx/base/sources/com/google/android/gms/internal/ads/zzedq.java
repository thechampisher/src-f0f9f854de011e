package com.google.android.gms.internal.ads;

import android.os.Binder;
import android.os.Bundle;
import com.google.common.util.concurrent.ListenableFuture;
import java.io.InputStream;
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.TimeUnit;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzedq {
    private final zzhbf zza;
    private final zzhbf zzb;
    private final zzefa zzc;
    private final zzilo zzd;

    public zzedq(zzhbf zzhbfVar, zzhbf zzhbfVar2, zzefa zzefaVar, zzilo zziloVar) {
        this.zza = zzhbfVar;
        this.zzb = zzhbfVar2;
        this.zzc = zzefaVar;
        this.zzd = zziloVar;
    }

    public final ListenableFuture zza(final zzcai zzcaiVar) {
        ListenableFuture listenableFutureZzh;
        String str = zzcaiVar.zzd;
        com.google.android.gms.ads.internal.zzt.zzc();
        if (com.google.android.gms.ads.internal.util.zzs.zzF(str)) {
            listenableFutureZzh = zzhav.zzc(new zzefw(1));
        } else {
            listenableFutureZzh = zzhav.zzh(this.zza.submit(new Callable() { // from class: com.google.android.gms.internal.ads.zzedp
                @Override // java.util.concurrent.Callable
                public final /* synthetic */ Object call() {
                    return this.zza.zzb(zzcaiVar);
                }
            }), ExecutionException.class, zzedm.zza, this.zzb);
        }
        final int callingUid = Binder.getCallingUid();
        return zzhav.zzh(listenableFutureZzh, zzefw.class, new zzhad() { // from class: com.google.android.gms.internal.ads.zzedn
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) {
                return this.zza.zzc(zzcaiVar, callingUid, (zzefw) obj);
            }
        }, this.zzb);
    }

    /* JADX WARN: Multi-variable type inference failed */
    final /* synthetic */ zzefx zzb(zzcai zzcaiVar) {
        return (zzefx) this.zzc.zza(zzcaiVar).get(((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgD)).intValue(), TimeUnit.SECONDS);
    }

    final /* synthetic */ ListenableFuture zzc(final zzcai zzcaiVar, int i, zzefw zzefwVar) {
        Bundle bundle;
        if (zzcaiVar != null && (bundle = zzcaiVar.zzm) != null) {
            bundle.putBoolean("ls", true);
        }
        return zzhav.zzj(((zzehn) this.zzd.zzb()).zzb(zzcaiVar, i), new zzhad() { // from class: com.google.android.gms.internal.ads.zzedo
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) {
                return zzhav.zza(new zzefx((InputStream) obj, zzcaiVar));
            }
        }, this.zzb);
    }
}
