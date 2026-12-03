package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzakc implements zzao {
    public final float zza;
    public final zzakb zzb;
    public final zzakb zzc;

    private zzakc(float f, zzakb zzakbVar, zzakb zzakbVar2) {
        this.zza = f;
        this.zzb = zzakbVar;
        this.zzc = zzakbVar2;
    }

    public static zzakc zzb(float f, int i, int i2) {
        zzakb zzakbVarZza = zzakb.zza(i);
        zzakb zzakbVarZza2 = zzakb.zza(i2);
        if (f <= 0.0f && zzakbVarZza == null && zzakbVarZza2 == null) {
            return null;
        }
        return new zzakc(f, zzakbVarZza, zzakbVarZza2);
    }

    public final boolean equals(Object obj) {
        if (!(obj instanceof zzakc)) {
            return false;
        }
        zzakc zzakcVar = (zzakc) obj;
        return Float.compare(this.zza, zzakcVar.zza) == 0 && Objects.equals(this.zzb, zzakcVar.zzb) && Objects.equals(this.zzc, zzakcVar.zzc);
    }

    public final int hashCode() {
        int iHashCode = Float.hashCode(this.zza) * 31;
        zzakb zzakbVar = this.zzb;
        int iHashCode2 = (iHashCode + (zzakbVar != null ? zzakbVar.hashCode() : 0)) * 31;
        zzakb zzakbVar2 = this.zzc;
        return iHashCode2 + (zzakbVar2 != null ? zzakbVar2.hashCode() : 0);
    }

    public final String toString() {
        String strValueOf = String.valueOf(this.zzb);
        String strValueOf2 = String.valueOf(this.zzc);
        float f = this.zza;
        int length = String.valueOf(f).length();
        StringBuilder sb = new StringBuilder(length + 37 + String.valueOf(strValueOf).length() + 10 + String.valueOf(strValueOf2).length());
        sb.append("ReplayGain Xing/Info: peak=");
        sb.append(f);
        sb.append(", field 1=");
        sb.append(strValueOf);
        sb.append(", field 2=");
        sb.append(strValueOf2);
        return sb.toString();
    }
}
