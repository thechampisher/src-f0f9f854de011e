package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;
import java.util.concurrent.Callable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzezx implements zzfbp {
    private final zzhbf zza;
    private final zzdzt zzb;

    zzezx(zzhbf zzhbfVar, zzdzt zzdztVar) {
        this.zza = zzhbfVar;
        this.zzb = zzdztVar;
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final ListenableFuture zza() {
        return this.zza.submit(new Callable() { // from class: com.google.android.gms.internal.ads.zzezw
            @Override // java.util.concurrent.Callable
            public final /* synthetic */ Object call() {
                return this.zza.zzc();
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final int zzb() {
        return 62;
    }

    final /* synthetic */ zzezy zzc() {
        return new zzezy(this.zzb.zzb());
    }
}
