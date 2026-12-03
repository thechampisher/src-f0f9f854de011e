package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhga extends zzhdw {
    private final String zza;
    private final zzhfz zzb;

    private zzhga(String str, zzhfz zzhfzVar) {
        this.zza = str;
        this.zzb = zzhfzVar;
    }

    public static zzhga zzb(String str, zzhfz zzhfzVar) {
        return new zzhga(str, zzhfzVar);
    }

    public final boolean equals(Object obj) {
        if (!(obj instanceof zzhga)) {
            return false;
        }
        zzhga zzhgaVar = (zzhga) obj;
        return zzhgaVar.zza.equals(this.zza) && zzhgaVar.zzb.equals(this.zzb);
    }

    public final int hashCode() {
        return Objects.hash(zzhga.class, this.zza, this.zzb);
    }

    public final String toString() {
        String string = this.zzb.toString();
        String str = this.zza;
        StringBuilder sb = new StringBuilder(String.valueOf(str).length() + 45 + string.length() + 1);
        sb.append("LegacyKmsAead Parameters (keyUri: ");
        sb.append(str);
        sb.append(", variant: ");
        sb.append(string);
        sb.append(")");
        return sb.toString();
    }

    @Override // com.google.android.gms.internal.ads.zzhde
    public final boolean zza() {
        return this.zzb != zzhfz.zzb;
    }

    public final String zzc() {
        return this.zza;
    }

    public final zzhfz zzd() {
        return this.zzb;
    }
}
