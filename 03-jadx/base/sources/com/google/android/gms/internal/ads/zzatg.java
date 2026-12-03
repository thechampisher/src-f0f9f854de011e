package com.google.android.gms.internal.ads;

import java.io.File;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzatg implements zzatj {
    final /* synthetic */ File zza;

    zzatg(zzatk zzatkVar, File file) {
        this.zza = file;
        Objects.requireNonNull(zzatkVar);
    }

    @Override // com.google.android.gms.internal.ads.zzatj
    public final File zza() {
        return this.zza;
    }
}
