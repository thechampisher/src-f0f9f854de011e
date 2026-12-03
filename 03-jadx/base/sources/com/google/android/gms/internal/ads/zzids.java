package com.google.android.gms.internal.ads;

import java.io.IOException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public class zzids extends IOException {
    private boolean zza;

    public zzids(IOException iOException) {
        super(iOException.getMessage(), iOException);
    }

    final void zza() {
        this.zza = true;
    }

    final boolean zzb() {
        return this.zza;
    }

    public zzids(String str) {
        super(str);
    }

    public zzids(String str, IOException iOException) {
        super("Unable to parse map entry.", iOException);
    }
}
