package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhhm extends zzhdw {
    private final zzhhl zza;

    private zzhhm(zzhhl zzhhlVar) {
        this.zza = zzhhlVar;
    }

    public static zzhhm zzb(zzhhl zzhhlVar) {
        return new zzhhm(zzhhlVar);
    }

    public final boolean equals(Object obj) {
        return (obj instanceof zzhhm) && ((zzhhm) obj).zza == this.zza;
    }

    public final int hashCode() {
        return Objects.hash(zzhhm.class, this.zza);
    }

    public final String toString() {
        String string = this.zza.toString();
        StringBuilder sb = new StringBuilder(string.length() + 40);
        sb.append("XChaCha20Poly1305 Parameters (variant: ");
        sb.append(string);
        sb.append(")");
        return sb.toString();
    }

    @Override // com.google.android.gms.internal.ads.zzhde
    public final boolean zza() {
        return this.zza != zzhhl.zzc;
    }

    public final zzhhl zzc() {
        return this.zza;
    }
}
