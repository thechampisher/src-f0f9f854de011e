package com.google.android.gms.internal.ads;

import java.util.Objects;
import java.util.concurrent.Callable;
import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzhah extends zzhai {
    final /* synthetic */ zzhaj zza;
    private final Callable zzc;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    zzhah(zzhaj zzhajVar, Callable callable, Executor executor) {
        super(zzhajVar, executor);
        Objects.requireNonNull(zzhajVar);
        this.zza = zzhajVar;
        this.zzc = callable;
    }

    @Override // com.google.android.gms.internal.ads.zzhbc
    final Object zza() throws Exception {
        return this.zzc.call();
    }

    @Override // com.google.android.gms.internal.ads.zzhai
    final void zzb(Object obj) {
        this.zza.zza(obj);
    }

    @Override // com.google.android.gms.internal.ads.zzhbc
    final String zzc() {
        return this.zzc.toString();
    }
}
