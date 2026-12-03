package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhgk extends zzhdw {
    private final zzhgj zza;
    private final String zzb;
    private final zzhgi zzc;
    private final zzhdw zzd;

    /* synthetic */ zzhgk(zzhgj zzhgjVar, String str, zzhgi zzhgiVar, zzhdw zzhdwVar, byte[] bArr) {
        this.zza = zzhgjVar;
        this.zzb = str;
        this.zzc = zzhgiVar;
        this.zzd = zzhdwVar;
    }

    public final boolean equals(Object obj) {
        if (!(obj instanceof zzhgk)) {
            return false;
        }
        zzhgk zzhgkVar = (zzhgk) obj;
        return zzhgkVar.zzc.equals(this.zzc) && zzhgkVar.zzd.equals(this.zzd) && zzhgkVar.zzb.equals(this.zzb) && zzhgkVar.zza.equals(this.zza);
    }

    public final int hashCode() {
        return Objects.hash(zzhgk.class, this.zzb, this.zzc, this.zzd, this.zza);
    }

    public final String toString() {
        zzhgj zzhgjVar = this.zza;
        zzhdw zzhdwVar = this.zzd;
        String strValueOf = String.valueOf(this.zzc);
        String strValueOf2 = String.valueOf(zzhdwVar);
        String strValueOf3 = String.valueOf(zzhgjVar);
        String str = this.zzb;
        int length = String.valueOf(str).length();
        int length2 = String.valueOf(strValueOf).length();
        StringBuilder sb = new StringBuilder(length + 64 + length2 + 27 + String.valueOf(strValueOf2).length() + 11 + String.valueOf(strValueOf3).length() + 1);
        sb.append("LegacyKmsEnvelopeAead Parameters (kekUri: ");
        sb.append(str);
        sb.append(", dekParsingStrategy: ");
        sb.append(strValueOf);
        sb.append(", dekParametersForNewKeys: ");
        sb.append(strValueOf2);
        sb.append(", variant: ");
        sb.append(strValueOf3);
        sb.append(")");
        return sb.toString();
    }

    @Override // com.google.android.gms.internal.ads.zzhde
    public final boolean zza() {
        return this.zza != zzhgj.zzb;
    }

    public final String zzb() {
        return this.zzb;
    }

    public final zzhgj zzc() {
        return this.zza;
    }

    public final zzhdw zzd() {
        return this.zzd;
    }
}
