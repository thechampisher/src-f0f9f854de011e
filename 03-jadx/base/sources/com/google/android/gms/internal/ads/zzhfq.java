package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhfq extends zzhdw {
    private final zzhfp zza;

    private zzhfq(zzhfp zzhfpVar) {
        this.zza = zzhfpVar;
    }

    public static zzhfq zzb(zzhfp zzhfpVar) {
        return new zzhfq(zzhfpVar);
    }

    public final boolean equals(Object obj) {
        return (obj instanceof zzhfq) && ((zzhfq) obj).zza == this.zza;
    }

    public final int hashCode() {
        return Objects.hash(zzhfq.class, this.zza);
    }

    public final String toString() {
        String string = this.zza.toString();
        StringBuilder sb = new StringBuilder(string.length() + 39);
        sb.append("ChaCha20Poly1305 Parameters (variant: ");
        sb.append(string);
        sb.append(")");
        return sb.toString();
    }

    @Override // com.google.android.gms.internal.ads.zzhde
    public final boolean zza() {
        return this.zza != zzhfp.zzc;
    }

    public final zzhfp zzc() {
        return this.zza;
    }
}
