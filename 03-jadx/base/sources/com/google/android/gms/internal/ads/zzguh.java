package com.google.android.gms.internal.ads;

import java.io.Serializable;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzguh extends zzgxg implements Serializable {
    final zzgsa zza;
    final zzgxg zzb;

    zzguh(zzgsa zzgsaVar, zzgxg zzgxgVar) {
        this.zza = zzgsaVar;
        this.zzb = zzgxgVar;
    }

    @Override // com.google.android.gms.internal.ads.zzgxg, java.util.Comparator
    public final int compare(Object obj, Object obj2) {
        zzgsa zzgsaVar = this.zza;
        return this.zzb.compare(zzgsaVar.apply(obj), zzgsaVar.apply(obj2));
    }

    @Override // java.util.Comparator
    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj instanceof zzguh) {
            zzguh zzguhVar = (zzguh) obj;
            if (this.zza.equals(zzguhVar.zza) && this.zzb.equals(zzguhVar.zzb)) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        return Objects.hash(this.zza, this.zzb);
    }

    public final String toString() {
        String string = this.zzb.toString();
        int length = string.length();
        String string2 = this.zza.toString();
        StringBuilder sb = new StringBuilder(length + 12 + string2.length() + 1);
        sb.append(string);
        sb.append(".onResultOf(");
        sb.append(string2);
        sb.append(")");
        return sb.toString();
    }
}
