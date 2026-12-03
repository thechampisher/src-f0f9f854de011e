package com.google.android.gms.internal.ads;

import java.util.Objects;
import java.util.concurrent.Executor;
import java.util.concurrent.atomic.AtomicReference;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcwi implements zzbdv {
    private final zzcjz zza;
    private final Executor zzb;
    private final AtomicReference zzc = new AtomicReference();

    zzcwi(zzcjz zzcjzVar, Executor executor) {
        this.zza = zzcjzVar;
        this.zzb = executor;
    }

    @Override // com.google.android.gms.internal.ads.zzbdv
    public final synchronized void zzdj(zzbdu zzbduVar) {
        final zzcjz zzcjzVar = this.zza;
        if (zzcjzVar != null) {
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzoa)).booleanValue()) {
                if (zzbduVar.zzj) {
                    if (!Boolean.TRUE.equals(this.zzc.getAndSet(true))) {
                        Executor executor = this.zzb;
                        Objects.requireNonNull(zzcjzVar);
                        executor.execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzcwh
                            @Override // java.lang.Runnable
                            public final /* synthetic */ void run() {
                                zzcjzVar.onResume();
                            }
                        });
                    }
                } else {
                    if (!Boolean.FALSE.equals(this.zzc.getAndSet(false))) {
                        Executor executor2 = this.zzb;
                        Objects.requireNonNull(zzcjzVar);
                        executor2.execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzcwg
                            @Override // java.lang.Runnable
                            public final /* synthetic */ void run() {
                                zzcjzVar.onPause();
                            }
                        });
                    }
                }
            }
        }
    }
}
