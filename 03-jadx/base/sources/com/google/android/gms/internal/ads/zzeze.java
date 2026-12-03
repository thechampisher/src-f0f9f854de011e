package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;
import java.util.concurrent.Callable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzeze implements zzfbp {
    private final zzhbf zza;
    private final zzebw zzb;

    zzeze(zzhbf zzhbfVar, zzebw zzebwVar) {
        this.zza = zzhbfVar;
        this.zzb = zzebwVar;
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final ListenableFuture zza() {
        return this.zza.submit(new Callable() { // from class: com.google.android.gms.internal.ads.zzezd
            @Override // java.util.concurrent.Callable
            public final /* synthetic */ Object call() {
                return this.zza.zzc();
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final int zzb() {
        return 23;
    }

    final /* synthetic */ zzezf zzc() {
        zzebw zzebwVar = this.zzb;
        return new zzezf(zzebwVar.zzg(), zzebwVar.zzd(), com.google.android.gms.ads.internal.zzt.zzo().zzk(), zzebwVar.zzq(), zzebwVar.zzm());
    }
}
