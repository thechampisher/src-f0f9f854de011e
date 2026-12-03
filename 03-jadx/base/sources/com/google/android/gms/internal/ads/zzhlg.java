package com.google.android.gms.internal.ads;

import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhlg {
    public static final zzhlg zza = new zzhlf().zza();
    private final Map zzb;

    public final boolean equals(Object obj) {
        if (obj instanceof zzhlg) {
            return this.zzb.equals(((zzhlg) obj).zzb);
        }
        return false;
    }

    public final int hashCode() {
        return this.zzb.hashCode();
    }

    public final String toString() {
        return this.zzb.toString();
    }

    public final boolean zza() {
        return this.zzb.isEmpty();
    }
}
