package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;
import java.util.concurrent.Callable;
import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhau {
    private final boolean zza;
    private final zzgvm zzb;

    /* synthetic */ zzhau(boolean z, zzgvm zzgvmVar, byte[] bArr) {
        this.zza = z;
        this.zzb = zzgvmVar;
    }

    public final ListenableFuture zza(Callable callable, Executor executor) {
        return new zzhaj(this.zzb, this.zza, executor, callable);
    }
}
