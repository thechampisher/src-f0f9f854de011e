package com.google.android.gms.internal.ads;

import android.content.Context;
import com.google.common.util.concurrent.ListenableFuture;
import java.util.concurrent.Callable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzeyp implements zzfbp {
    private final Context zza;
    private final zzhbf zzb;

    zzeyp(zzhbf zzhbfVar, Context context) {
        this.zzb = zzhbfVar;
        this.zza = context;
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final ListenableFuture zza() {
        return this.zzb.submit(new Callable() { // from class: com.google.android.gms.internal.ads.zzeyo
            @Override // java.util.concurrent.Callable
            public final /* synthetic */ Object call() {
                return this.zza.zzc();
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final int zzb() {
        return 57;
    }

    final /* synthetic */ zzeyq zzc() {
        com.google.android.gms.ads.internal.zzt.zzc();
        return new zzeyq(com.google.android.gms.ads.internal.util.zzs.zzu(this.zza));
    }
}
