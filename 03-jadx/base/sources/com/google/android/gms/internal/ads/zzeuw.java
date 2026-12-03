package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;
import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzeuw implements zzfbp {
    private final Executor zza;
    private final zzcei zzb;

    zzeuw(Executor executor, zzcei zzceiVar) {
        this.zza = executor;
        this.zzb = zzceiVar;
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final ListenableFuture zza() {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzdO)).booleanValue()) {
            return zzhav.zza(new zzeux(null));
        }
        zzcei zzceiVar = this.zzb;
        return zzhav.zzk(zzceiVar.zzq(), zzeuv.zza, this.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final int zzb() {
        return 10;
    }
}
