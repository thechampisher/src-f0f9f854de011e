package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhtv extends zzhwn {
    private final zzhtt zza;
    private final zzhtr zzb;
    private final zzhts zzc;
    private final zzhtu zzd;

    /* synthetic */ zzhtv(zzhtt zzhttVar, zzhtr zzhtrVar, zzhts zzhtsVar, zzhtu zzhtuVar, byte[] bArr) {
        this.zza = zzhttVar;
        this.zzb = zzhtrVar;
        this.zzc = zzhtsVar;
        this.zzd = zzhtuVar;
    }

    public static zzhtq zzb() {
        return new zzhtq(null);
    }

    public final boolean equals(Object obj) {
        if (!(obj instanceof zzhtv)) {
            return false;
        }
        zzhtv zzhtvVar = (zzhtv) obj;
        return zzhtvVar.zza == this.zza && zzhtvVar.zzb == this.zzb && zzhtvVar.zzc == this.zzc && zzhtvVar.zzd == this.zzd;
    }

    public final int hashCode() {
        return Objects.hash(zzhtv.class, this.zza, this.zzb, this.zzc, this.zzd);
    }

    public final String toString() {
        String string = this.zzd.toString();
        int length = string.length();
        String string2 = this.zzc.toString();
        int length2 = string2.length();
        String string3 = this.zza.toString();
        int length3 = string3.length();
        String string4 = this.zzb.toString();
        StringBuilder sb = new StringBuilder(length + 39 + length2 + 12 + length3 + 9 + string4.length() + 1);
        sb.append("ECDSA Parameters (variant: ");
        sb.append(string);
        sb.append(", hashType: ");
        sb.append(string2);
        sb.append(", encoding: ");
        sb.append(string3);
        sb.append(", curve: ");
        sb.append(string4);
        sb.append(")");
        return sb.toString();
    }

    @Override // com.google.android.gms.internal.ads.zzhde
    public final boolean zza() {
        return this.zzd != zzhtu.zzd;
    }

    public final zzhtt zzc() {
        return this.zza;
    }

    public final zzhtr zzd() {
        return this.zzb;
    }

    public final zzhts zze() {
        return this.zzc;
    }

    public final zzhtu zzf() {
        return this.zzd;
    }
}
