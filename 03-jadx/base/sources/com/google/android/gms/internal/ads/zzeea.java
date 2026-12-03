package com.google.android.gms.internal.ads;

import android.content.Context;
import android.webkit.CookieManager;
import java.util.Objects;
import java.util.concurrent.Callable;
import java.util.concurrent.TimeUnit;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzeea implements zzilu {
    private final zzimd zza;
    private final zzimd zzb;

    private zzeea(zzimd zzimdVar, zzimd zzimdVar2) {
        this.zza = zzimdVar;
        this.zzb = zzimdVar2;
    }

    public static zzeea zza(zzimd zzimdVar, zzimd zzimdVar2) {
        return new zzeea(zzimdVar, zzimdVar2);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* synthetic */ Object zzb() {
        zzfop zzfopVar = (zzfop) this.zza.zzb();
        final CookieManager cookieManagerZza = com.google.android.gms.ads.internal.zzt.zzf().zza((Context) this.zzb.zzb());
        zzfoj zzfojVar = zzfoj.WEBVIEW_COOKIE;
        Objects.requireNonNull(zzfopVar);
        return zzfoa.zzb(new Callable() { // from class: com.google.android.gms.internal.ads.zzedv
            @Override // java.util.concurrent.Callable
            public final /* synthetic */ Object call() {
                CookieManager cookieManager = cookieManagerZza;
                if (cookieManager == null) {
                    return "";
                }
                return cookieManager.getCookie((String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzbz));
            }
        }, zzfojVar, zzfopVar).zzh(1L, TimeUnit.SECONDS).zzf(Exception.class, zzeds.zza).zzi();
    }
}
