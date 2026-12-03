package com.google.android.gms.internal.ads;

import java.util.List;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzamp {
    public static void zza(zzamq zzamqVar, zzamu zzamuVar, zzds zzdsVar) {
        for (int i = 0; i < zzamqVar.zza(); i++) {
            long jZzb = zzamqVar.zzb(i);
            List listZzc = zzamqVar.zzc(jZzb);
            if (!listZzc.isEmpty()) {
                if (i == zzamqVar.zza() - 1) {
                    throw new IllegalStateException();
                }
                long jZzb2 = zzamqVar.zzb(i + 1) - zzamqVar.zzb(i);
                if (jZzb2 > 0) {
                    zzdsVar.zza(new zzamn(listZzc, jZzb, jZzb2));
                }
            }
        }
    }
}
