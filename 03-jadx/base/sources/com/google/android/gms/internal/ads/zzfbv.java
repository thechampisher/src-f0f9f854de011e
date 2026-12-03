package com.google.android.gms.internal.ads;

import android.content.Context;
import com.google.common.util.concurrent.ListenableFuture;
import java.util.concurrent.Callable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfbv implements zzfbp {
    private final Context zza;
    private final zzhbf zzb;

    zzfbv(Context context, zzhbf zzhbfVar) {
        this.zza = context;
        this.zzb = zzhbfVar;
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final ListenableFuture zza() {
        return ((Boolean) zzbjn.zzb.zze()).booleanValue() ? this.zzb.submit(new Callable() { // from class: com.google.android.gms.internal.ads.zzfbu
            @Override // java.util.concurrent.Callable
            public final /* synthetic */ Object call() {
                return this.zza.zzc();
            }
        }) : zzhav.zza(new zzfbw(-1, -1));
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final int zzb() {
        return 59;
    }

    final /* synthetic */ zzfbw zzc() {
        Context context = this.zza;
        return new zzfbw(zzbhg.zzc(context), zzbhg.zzd(context));
    }
}
