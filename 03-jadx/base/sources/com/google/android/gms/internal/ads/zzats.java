package com.google.android.gms.internal.ads;

import android.content.Context;
import java.io.File;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzats implements zzatj {
    final /* synthetic */ Context zza;
    private File zzb = null;

    zzats(Context context) {
        this.zza = context;
    }

    @Override // com.google.android.gms.internal.ads.zzatj
    public final File zza() {
        if (this.zzb == null) {
            this.zzb = new File(this.zza.getCacheDir(), "volley");
        }
        return this.zzb;
    }
}
