package com.google.android.gms.internal.ads;

import android.content.Context;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzftk {
    private boolean zza;

    final boolean zza() {
        return this.zza;
    }

    final void zzb(Context context) {
        zzfvj.zzb(context, "Application Context cannot be null");
        if (this.zza) {
            return;
        }
        this.zza = true;
        zzfur.zza().zzb(context);
        zzfui.zza().zzd(context);
        zzfve.zza(context);
        zzfvf.zza(context);
        zzfvi.zza(context);
        zzfuo.zza().zzc(context);
        zzfuh.zza().zzc(context);
        zzfut.zza().zzb(context);
    }
}
