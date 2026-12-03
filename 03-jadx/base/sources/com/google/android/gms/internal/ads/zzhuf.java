package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhuf extends zzhwn {
    private final zzhue zza;

    private zzhuf(zzhue zzhueVar) {
        this.zza = zzhueVar;
    }

    public static zzhuf zzb(zzhue zzhueVar) {
        return new zzhuf(zzhueVar);
    }

    public final boolean equals(Object obj) {
        return (obj instanceof zzhuf) && ((zzhuf) obj).zza == this.zza;
    }

    public final int hashCode() {
        return Objects.hash(zzhuf.class, this.zza);
    }

    public final String toString() {
        String string = this.zza.toString();
        StringBuilder sb = new StringBuilder(string.length() + 30);
        sb.append("Ed25519 Parameters (variant: ");
        sb.append(string);
        sb.append(")");
        return sb.toString();
    }

    @Override // com.google.android.gms.internal.ads.zzhde
    public final boolean zza() {
        return this.zza != zzhue.zzd;
    }

    public final zzhue zzc() {
        return this.zza;
    }
}
