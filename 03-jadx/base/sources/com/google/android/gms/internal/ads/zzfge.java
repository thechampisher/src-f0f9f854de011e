package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzfge implements zzfml {
    private final zzfhb zza;

    public zzfge(zzfhb zzfhbVar) {
        this.zza = zzfhbVar;
    }

    @Override // com.google.android.gms.internal.ads.zzfml
    public final ListenableFuture zza(zzfmm zzfmmVar) {
        zzfgh zzfghVar = (zzfgh) zzfmmVar;
        return ((zzfgd) this.zza).zzb(zzfghVar.zzb, zzfghVar.zza, null);
    }

    @Override // com.google.android.gms.internal.ads.zzfml
    public final void zzb(zzfmb zzfmbVar) {
        zzfmbVar.zza = ((zzfgd) this.zza).zza();
    }
}
