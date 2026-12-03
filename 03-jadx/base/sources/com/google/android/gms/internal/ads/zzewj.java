package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;
import java.util.concurrent.Callable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzewj implements zzfbp {
    private final zzhbf zza;
    private final zzdwm zzb;
    private final String zzc;
    private final zzfkd zzd;

    public zzewj(zzhbf zzhbfVar, zzdwm zzdwmVar, zzfkd zzfkdVar, String str) {
        this.zza = zzhbfVar;
        this.zzb = zzdwmVar;
        this.zzd = zzfkdVar;
        this.zzc = str;
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final ListenableFuture zza() {
        return this.zza.submit(new Callable() { // from class: com.google.android.gms.internal.ads.zzewi
            @Override // java.util.concurrent.Callable
            public final /* synthetic */ Object call() {
                return this.zza.zzc();
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final int zzb() {
        return 17;
    }

    final /* synthetic */ zzewk zzc() {
        zzfkd zzfkdVar = this.zzd;
        zzdwm zzdwmVar = this.zzb;
        return new zzewk(zzdwmVar.zzb(zzfkdVar.zzg, this.zzc), zzdwmVar.zzc());
    }
}
