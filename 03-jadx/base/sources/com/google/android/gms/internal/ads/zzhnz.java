package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhnz extends zzhoc {
    private final int zza;
    private final int zzb;
    private final zzhny zzc;
    private final zzhnx zzd;

    /* synthetic */ zzhnz(int i, int i2, zzhny zzhnyVar, zzhnx zzhnxVar, byte[] bArr) {
        this.zza = i;
        this.zzb = i2;
        this.zzc = zzhnyVar;
        this.zzd = zzhnxVar;
    }

    public static zzhnw zzb() {
        return new zzhnw(null);
    }

    public final boolean equals(Object obj) {
        if (!(obj instanceof zzhnz)) {
            return false;
        }
        zzhnz zzhnzVar = (zzhnz) obj;
        return zzhnzVar.zza == this.zza && zzhnzVar.zze() == zze() && zzhnzVar.zzc == this.zzc && zzhnzVar.zzd == this.zzd;
    }

    public final int hashCode() {
        return Objects.hash(zzhnz.class, Integer.valueOf(this.zza), Integer.valueOf(this.zzb), this.zzc, this.zzd);
    }

    public final String toString() {
        zzhnx zzhnxVar = this.zzd;
        String strValueOf = String.valueOf(this.zzc);
        String strValueOf2 = String.valueOf(zzhnxVar);
        int length = String.valueOf(strValueOf).length();
        int length2 = String.valueOf(strValueOf2).length();
        int i = this.zzb;
        int length3 = String.valueOf(i).length();
        int i2 = this.zza;
        StringBuilder sb = new StringBuilder(length + 38 + length2 + 2 + length3 + 16 + String.valueOf(i2).length() + 10);
        sb.append("HMAC Parameters (variant: ");
        sb.append(strValueOf);
        sb.append(", hashType: ");
        sb.append(strValueOf2);
        sb.append(", ");
        sb.append(i);
        sb.append("-byte tags, and ");
        sb.append(i2);
        sb.append("-byte key)");
        return sb.toString();
    }

    @Override // com.google.android.gms.internal.ads.zzhde
    public final boolean zza() {
        return this.zzc != zzhny.zzd;
    }

    public final int zzc() {
        return this.zza;
    }

    public final int zzd() {
        return this.zzb;
    }

    public final int zze() {
        zzhny zzhnyVar = this.zzc;
        if (zzhnyVar == zzhny.zzd) {
            return this.zzb;
        }
        if (zzhnyVar == zzhny.zza || zzhnyVar == zzhny.zzb || zzhnyVar == zzhny.zzc) {
            return this.zzb + 5;
        }
        throw new IllegalStateException("Unknown variant");
    }

    public final zzhny zzf() {
        return this.zzc;
    }

    public final zzhnx zzg() {
        return this.zzd;
    }
}
