package com.google.android.gms.internal.ads;

import java.util.Set;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zziah extends zziaf {
    private final zziav zza = new zziav(false);

    public final boolean equals(Object obj) {
        if (obj != this) {
            return (obj instanceof zziah) && ((zziah) obj).zza.equals(this.zza);
        }
        return true;
    }

    public final int hashCode() {
        return this.zza.hashCode();
    }

    public final void zza(String str, zziaf zziafVar) {
        this.zza.put(str, zziafVar);
    }

    public final Set zzb() {
        return this.zza.entrySet();
    }

    public final boolean zzc(String str) {
        return this.zza.containsKey(str);
    }

    public final zziaf zzh(String str) {
        return (zziaf) this.zza.get(str);
    }
}
