package com.google.android.gms.internal.ads;

import android.os.SystemClock;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzasz {
    public static final boolean zza = zzata.zzb;
    private final List zzb = new ArrayList();
    private boolean zzc = false;

    zzasz() {
    }

    protected final void finalize() throws Throwable {
        if (this.zzc) {
            return;
        }
        zzb("Request on the loose");
        zzata.zzc("Marker log finalized without finish() - uncaught exit point for request", new Object[0]);
    }

    public final synchronized void zza(String str, long j) {
        if (this.zzc) {
            throw new IllegalStateException("Marker added to finished log");
        }
        this.zzb.add(new zzasy(str, j, SystemClock.elapsedRealtime()));
    }

    public final synchronized void zzb(String str) {
        this.zzc = true;
        List<zzasy> list = this.zzb;
        long j = list.size() == 0 ? 0L : ((zzasy) list.get(list.size() - 1)).zzc - ((zzasy) list.get(0)).zzc;
        if (j > 0) {
            long j2 = ((zzasy) list.get(0)).zzc;
            zzata.zzb("(%-4d ms) %s", Long.valueOf(j), str);
            for (zzasy zzasyVar : list) {
                long j3 = zzasyVar.zzc;
                zzata.zzb("(+%-4d) [%2d] %s", Long.valueOf(j3 - j2), Long.valueOf(zzasyVar.zzb), zzasyVar.zza);
                j2 = j3;
            }
        }
    }
}
