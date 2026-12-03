package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhnl extends zzhoc {
    private final int zza;
    private final int zzb;
    private final zzhnk zzc;

    /* synthetic */ zzhnl(int i, int i2, zzhnk zzhnkVar, byte[] bArr) {
        this.zza = i;
        this.zzb = i2;
        this.zzc = zzhnkVar;
    }

    public static zzhnj zzb() {
        return new zzhnj(null);
    }

    public final boolean equals(Object obj) {
        if (!(obj instanceof zzhnl)) {
            return false;
        }
        zzhnl zzhnlVar = (zzhnl) obj;
        return zzhnlVar.zza == this.zza && zzhnlVar.zze() == zze() && zzhnlVar.zzc == this.zzc;
    }

    public final int hashCode() {
        return Objects.hash(zzhnl.class, Integer.valueOf(this.zza), Integer.valueOf(this.zzb), this.zzc);
    }

    public final String toString() {
        String strValueOf = String.valueOf(this.zzc);
        int length = String.valueOf(strValueOf).length();
        int i = this.zzb;
        int length2 = String.valueOf(i).length();
        int i2 = this.zza;
        StringBuilder sb = new StringBuilder(length + 32 + length2 + 16 + String.valueOf(i2).length() + 10);
        sb.append("AES-CMAC Parameters (variant: ");
        sb.append(strValueOf);
        sb.append(", ");
        sb.append(i);
        sb.append("-byte tags, and ");
        sb.append(i2);
        sb.append("-byte key)");
        return sb.toString();
    }

    @Override // com.google.android.gms.internal.ads.zzhde
    public final boolean zza() {
        return this.zzc != zzhnk.zzd;
    }

    public final int zzc() {
        return this.zza;
    }

    public final int zzd() {
        return this.zzb;
    }

    public final int zze() {
        zzhnk zzhnkVar = this.zzc;
        if (zzhnkVar == zzhnk.zzd) {
            return this.zzb;
        }
        if (zzhnkVar == zzhnk.zza || zzhnkVar == zzhnk.zzb || zzhnkVar == zzhnk.zzc) {
            return this.zzb + 5;
        }
        throw new IllegalStateException("Unknown variant");
    }

    public final zzhnk zzf() {
        return this.zzc;
    }
}
