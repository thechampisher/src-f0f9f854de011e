package com.google.android.gms.internal.ads;

import android.content.Context;
import android.content.IntentFilter;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfvi {
    private static int zza = 2;

    public static void zza(Context context) {
        context.registerReceiver(new zzfvh(), new IntentFilter("android.media.action.HDMI_AUDIO_PLUG"));
    }

    public static int zzb() {
        if (zzfve.zzb() != zzftr.CTV) {
            return 2;
        }
        return zza;
    }
}
