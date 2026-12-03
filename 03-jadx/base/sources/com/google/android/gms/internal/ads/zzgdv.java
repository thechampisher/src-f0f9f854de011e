package com.google.android.gms.internal.ads;

import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzgdv implements zzgea {
    private final byte[] zza;

    public zzgdv(byte[] bArr) {
        this.zza = bArr;
    }

    @Override // com.google.android.gms.internal.ads.zzgea
    public final /* synthetic */ void zza(Object obj, OutputStream outputStream) throws IOException {
        outputStream.write((byte[]) obj);
    }

    @Override // com.google.android.gms.internal.ads.zzgea
    public final /* bridge */ /* synthetic */ Object zzb(InputStream inputStream) {
        try {
            return zzgym.zza(inputStream);
        } catch (IOException e) {
            throw new zzgdw("Cannot read bytes.", e);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzgea
    public final /* synthetic */ Object zzc() {
        return this.zza;
    }
}
