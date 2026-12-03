package com.google.android.gms.internal.ads;

import android.content.Context;
import java.io.IOException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzgbm extends zzgbk {
    private static zzgbm zzd;

    private zzgbm(Context context) {
        super(context, "paidv2_id", "paidv2_creation_time", "PaidV2LifecycleImpl");
    }

    public static final zzgbm zzh(Context context) {
        zzgbm zzgbmVar;
        synchronized (zzgbm.class) {
            if (zzd == null) {
                zzd = new zzgbm(context);
            }
            zzgbmVar = zzd;
        }
        return zzgbmVar;
    }

    public final zzgbh zzi(long j, boolean z) throws IOException {
        synchronized (zzgbm.class) {
            if (this.zzc.zzc()) {
                return zza(null, null, j, z);
            }
            return new zzgbh();
        }
    }

    public final void zzj() throws IOException {
        synchronized (zzgbm.class) {
            if (zzg(false)) {
                zzc(false);
            }
        }
    }
}
