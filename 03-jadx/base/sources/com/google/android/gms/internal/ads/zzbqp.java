package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzbqp implements zzhad {
    final /* synthetic */ zzbqh zza;

    zzbqp(zzbqt zzbqtVar, zzbqh zzbqhVar) {
        this.zza = zzbqhVar;
        Objects.requireNonNull(zzbqtVar);
    }

    @Override // com.google.android.gms.internal.ads.zzhad
    public final /* bridge */ /* synthetic */ ListenableFuture zza(Object obj) throws Exception {
        zzcfb zzcfbVar = new zzcfb();
        ((zzbqn) obj).zze(this.zza, new zzbqo(this, zzcfbVar));
        return zzcfbVar;
    }
}
