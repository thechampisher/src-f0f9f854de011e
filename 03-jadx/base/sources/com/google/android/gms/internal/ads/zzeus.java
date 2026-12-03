package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;
import java.util.concurrent.Callable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzeus implements zzfbp {
    private final zzhbf zza;
    private final zzfkd zzb;
    private final zzcen zzc;

    public zzeus(zzhbf zzhbfVar, zzfkd zzfkdVar, zzcen zzcenVar) {
        this.zza = zzhbfVar;
        this.zzb = zzfkdVar;
        this.zzc = zzcenVar;
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final ListenableFuture zza() {
        return this.zza.submit(new Callable() { // from class: com.google.android.gms.internal.ads.zzeur
            @Override // java.util.concurrent.Callable
            public final /* synthetic */ Object call() {
                return this.zza.zzc();
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final int zzb() {
        return 9;
    }

    final /* synthetic */ zzeut zzc() {
        return new zzeut(this.zzb.zzk, this.zzc.zzl());
    }
}
