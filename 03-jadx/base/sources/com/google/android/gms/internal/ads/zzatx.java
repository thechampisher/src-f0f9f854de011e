package com.google.android.gms.internal.ads;

import java.io.Closeable;
import java.io.IOException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzatx extends zzilf implements Closeable {
    static {
        zzilm.zzb(zzatx.class);
    }

    public zzatx(zzilg zzilgVar, zzatw zzatwVar) throws IOException {
        zzd(zzilgVar, zzilgVar.zzb(), zzatwVar);
    }

    @Override // com.google.android.gms.internal.ads.zzilf, java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws IOException {
    }

    @Override // com.google.android.gms.internal.ads.zzilf
    public final String toString() {
        String string = this.zzc.toString();
        StringBuilder sb = new StringBuilder(String.valueOf(string).length() + 7);
        sb.append("model(");
        sb.append(string);
        sb.append(")");
        return sb.toString();
    }
}
