package com.google.android.gms.internal.ads;

import java.util.List;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzajh implements zzao {
    public final List zza;

    public zzajh(List list) {
        this.zza = list;
        boolean z = false;
        if (!list.isEmpty()) {
            long j = ((zzajg) list.get(0)).zzb;
            for (int i = 1; i < list.size(); i++) {
                if (((zzajg) list.get(i)).zza < j) {
                    z = true;
                    break;
                }
                j = ((zzajg) list.get(i)).zzb;
            }
        }
        zzgsj.zza(!z);
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        return this.zza.equals(((zzajh) obj).zza);
    }

    public final int hashCode() {
        return this.zza.hashCode();
    }

    public final String toString() {
        return "SlowMotion: segments=".concat(this.zza.toString());
    }
}
