package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzbfd {
    final long zza;
    final String zzb;
    final int zzc;

    zzbfd(long j, String str, int i) {
        this.zza = j;
        this.zzb = str;
        this.zzc = i;
    }

    public final boolean equals(Object obj) {
        if (!(obj instanceof zzbfd)) {
            return false;
        }
        zzbfd zzbfdVar = (zzbfd) obj;
        return zzbfdVar.zza == this.zza && zzbfdVar.zzc == this.zzc;
    }

    public final int hashCode() {
        return (int) this.zza;
    }
}
