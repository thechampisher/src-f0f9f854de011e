package com.google.android.gms.internal.ads;

import java.io.IOException;
import java.io.InputStream;
import java.io.PushbackInputStream;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzbgl extends PushbackInputStream {
    final /* synthetic */ zzbgo zza;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    zzbgl(zzbgo zzbgoVar, InputStream inputStream, int i) {
        super(inputStream, 1);
        Objects.requireNonNull(zzbgoVar);
        this.zza = zzbgoVar;
    }

    @Override // java.io.PushbackInputStream, java.io.FilterInputStream, java.io.InputStream, java.io.Closeable, java.lang.AutoCloseable
    public final synchronized void close() throws IOException {
        this.zza.zzc.zzb();
        super.close();
    }
}
