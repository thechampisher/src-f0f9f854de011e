package com.google.android.gms.internal.ads;

import android.content.pm.PackageInfo;
import com.google.common.util.concurrent.ListenableFuture;
import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfcu implements zzfbp {
    private final Executor zza;
    private final String zzb;

    public zzfcu(zzcea zzceaVar, Executor executor, String str, PackageInfo packageInfo, int i) {
        this.zza = executor;
        this.zzb = str;
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final ListenableFuture zza() {
        ListenableFuture listenableFutureZza = zzhav.zza(this.zzb);
        zzfct zzfctVar = zzfct.zza;
        Executor executor = this.zza;
        return zzhav.zzh(zzhav.zzk(listenableFutureZza, zzfctVar, executor), Throwable.class, new zzhad() { // from class: com.google.android.gms.internal.ads.zzfcs
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) {
                return this.zza.zzc((Throwable) obj);
            }
        }, executor);
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final int zzb() {
        return 41;
    }

    final /* synthetic */ ListenableFuture zzc(Throwable th) {
        return zzhav.zza(new zzfcv(this.zzb));
    }
}
