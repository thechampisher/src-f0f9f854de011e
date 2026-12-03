package com.google.android.gms.internal.ads;

import java.io.IOException;
import java.io.OutputStream;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhcj {
    private final OutputStream zza;

    private zzhcj(OutputStream outputStream) {
        this.zza = outputStream;
    }

    public static zzhcj zzb(OutputStream outputStream) {
        return new zzhcj(outputStream);
    }

    public final void zza(zzhsa zzhsaVar) throws IOException {
        try {
            zzhsaVar.zzaO(this.zza);
        } finally {
            this.zza.close();
        }
    }
}
