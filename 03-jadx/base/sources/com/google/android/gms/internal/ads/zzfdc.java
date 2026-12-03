package com.google.android.gms.internal.ads;

import android.content.Context;
import com.google.common.util.concurrent.ListenableFuture;
import java.util.concurrent.Callable;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfdc implements zzfbp {
    final zzhbf zza;

    public zzfdc(zzbgj zzbgjVar, zzhbf zzhbfVar, Context context) {
        this.zza = zzhbfVar;
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final ListenableFuture zza() {
        return this.zza.submit(new Callable(this) { // from class: com.google.android.gms.internal.ads.zzfdb
            @Override // java.util.concurrent.Callable
            public final /* synthetic */ Object call() {
                return new zzfdd(new JSONObject());
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final int zzb() {
        return 45;
    }
}
