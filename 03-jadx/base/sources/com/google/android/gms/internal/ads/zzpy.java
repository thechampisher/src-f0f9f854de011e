package com.google.android.gms.internal.ads;

import android.media.metrics.LogSessionId;
import android.os.Build;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzpy {
    public static final zzpy zza;
    public final String zzb;
    private final zzpx zzc;

    static {
        new zzpy("");
        zza = new zzpy("preload");
    }

    public zzpy(String str) {
        this.zzb = str;
        this.zzc = Build.VERSION.SDK_INT >= 31 ? new zzpx() : null;
    }

    public final synchronized LogSessionId zza() {
        zzpx zzpxVar;
        zzpxVar = this.zzc;
        if (zzpxVar == null) {
            throw null;
        }
        return zzpxVar.zza;
    }

    public final synchronized void zzb(LogSessionId logSessionId) {
        zzpx zzpxVar = this.zzc;
        if (zzpxVar == null) {
            throw null;
        }
        zzgsj.zzi(zzpxVar.zza.equals(LogSessionId.LOG_SESSION_ID_NONE));
        zzpxVar.zza = logSessionId;
    }
}
