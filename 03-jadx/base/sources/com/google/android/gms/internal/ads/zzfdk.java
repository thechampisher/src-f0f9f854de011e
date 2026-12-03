package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;
import java.util.concurrent.Callable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfdk implements zzfbp {
    public zzfdk(zzcdx zzcdxVar, zzhbf zzhbfVar, String str) {
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final ListenableFuture zza() {
        final ListenableFuture listenableFutureZza = zzhav.zza(null);
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgO)).booleanValue()) {
            listenableFutureZza = zzhav.zza(null);
        }
        final ListenableFuture listenableFutureZza2 = zzhav.zza(null);
        return zzhav.zzo(listenableFutureZza, listenableFutureZza2).zza(new Callable() { // from class: com.google.android.gms.internal.ads.zzfdj
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.concurrent.Callable
            public final /* synthetic */ Object call() {
                return new zzfdl((String) listenableFutureZza.get(), (String) listenableFutureZza2.get());
            }
        }, zzcew.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final int zzb() {
        return 47;
    }
}
