package com.google.android.gms.internal.ads;

import com.google.android.gms.common.internal.Preconditions;
import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzbpq implements zzbov {
    private final zzebw zza;

    public zzbpq(zzebw zzebwVar) {
        Preconditions.checkNotNull(zzebwVar, "The Inspector Manager must not be null");
        this.zza = zzebwVar;
    }

    @Override // com.google.android.gms.internal.ads.zzbov
    public final void zza(Object obj, Map map) {
        if (map == null || !map.containsKey("extras")) {
            return;
        }
        long j = Long.MAX_VALUE;
        if (map.containsKey("expires")) {
            try {
                j = Long.parseLong((String) map.get("expires"));
            } catch (NumberFormatException unused) {
            }
        }
        this.zza.zzi((String) map.get("extras"), j);
    }
}
