package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;
import java.util.List;
import java.util.concurrent.Callable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfdo implements zzfbp {
    final zzhbf zza;
    final List zzb;

    public zzfdo(zzbhf zzbhfVar, zzhbf zzhbfVar, List list) {
        this.zza = zzhbfVar;
        this.zzb = list;
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final ListenableFuture zza() {
        return this.zza.submit(new Callable() { // from class: com.google.android.gms.internal.ads.zzfdn
            @Override // java.util.concurrent.Callable
            public final /* synthetic */ Object call() {
                return new zzfdp(this.zza.zzb);
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final int zzb() {
        return 48;
    }
}
