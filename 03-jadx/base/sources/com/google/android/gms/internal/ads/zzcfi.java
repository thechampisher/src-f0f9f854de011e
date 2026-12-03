package com.google.android.gms.internal.ads;

import java.util.concurrent.atomic.AtomicInteger;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
@Deprecated
public class zzcfi {
    private final zzcfb zza;
    private final AtomicInteger zzb;

    public zzcfi() {
        zzcfb zzcfbVar = new zzcfb();
        this.zza = zzcfbVar;
        this.zzb = new AtomicInteger(0);
        zzhav.zzr(zzcfbVar, new zzcfg(this), zzcew.zzh);
    }

    @Deprecated
    public final void zze(zzcff zzcffVar, zzcfd zzcfdVar) {
        zzhav.zzr(this.zza, new zzcfh(this, zzcffVar, zzcfdVar), zzcew.zzh);
    }

    @Deprecated
    public final void zzf(Object obj) {
        this.zza.zzc(obj);
    }

    @Deprecated
    public final void zzg() {
        this.zza.zzd(new Exception());
    }

    @Deprecated
    public final void zzh(Throwable th, String str) {
        this.zza.zzd(th);
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zziF)).booleanValue()) {
            com.google.android.gms.ads.internal.zzt.zzh().zzh(th, str);
        }
    }

    @Deprecated
    public final int zzi() {
        return this.zzb.get();
    }

    final /* synthetic */ AtomicInteger zzj() {
        return this.zzb;
    }
}
