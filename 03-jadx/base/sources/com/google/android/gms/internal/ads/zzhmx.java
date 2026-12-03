package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzhmx {
    private final Class zza;
    private final zzhzy zzb;

    /* synthetic */ zzhmx(Class cls, zzhzy zzhzyVar, byte[] bArr) {
        this.zza = cls;
        this.zzb = zzhzyVar;
    }

    public final boolean equals(Object obj) {
        if (!(obj instanceof zzhmx)) {
            return false;
        }
        zzhmx zzhmxVar = (zzhmx) obj;
        return zzhmxVar.zza.equals(this.zza) && zzhmxVar.zzb.equals(this.zzb);
    }

    public final int hashCode() {
        return Objects.hash(this.zza, this.zzb);
    }

    public final String toString() {
        zzhzy zzhzyVar = this.zzb;
        String simpleName = this.zza.getSimpleName();
        String strValueOf = String.valueOf(zzhzyVar);
        StringBuilder sb = new StringBuilder(String.valueOf(simpleName).length() + 21 + String.valueOf(strValueOf).length());
        sb.append(simpleName);
        sb.append(", object identifier: ");
        sb.append(strValueOf);
        return sb.toString();
    }
}
