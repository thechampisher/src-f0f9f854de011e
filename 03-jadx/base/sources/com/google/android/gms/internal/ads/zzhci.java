package com.google.android.gms.internal.ads;

import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.io.InputStream;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhci implements zzhda {
    private final InputStream zza;

    private zzhci(InputStream inputStream) {
        this.zza = inputStream;
    }

    public static zzhda zza(byte[] bArr) {
        return new zzhci(new ByteArrayInputStream(bArr));
    }

    @Override // com.google.android.gms.internal.ads.zzhda
    public final zzhsa zzb() throws IOException {
        try {
            return zzhsa.zzg(this.zza, zzicn.zza());
        } finally {
            this.zza.close();
        }
    }
}
