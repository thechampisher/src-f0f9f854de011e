package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzagh {
    public final zzagk zza;
    public final zzagk zzb;

    public zzagh(zzagk zzagkVar, zzagk zzagkVar2) {
        this.zza = zzagkVar;
        this.zzb = zzagkVar2;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && getClass() == obj.getClass()) {
            zzagh zzaghVar = (zzagh) obj;
            if (this.zza.equals(zzaghVar.zza) && this.zzb.equals(zzaghVar.zzb)) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        return (this.zza.hashCode() * 31) + this.zzb.hashCode();
    }

    public final String toString() {
        zzagk zzagkVar = this.zza;
        zzagk zzagkVar2 = this.zzb;
        String string = zzagkVar.toString();
        String strConcat = zzagkVar.equals(zzagkVar2) ? "" : ", ".concat(zzagkVar2.toString());
        StringBuilder sb = new StringBuilder(string.length() + 1 + strConcat.length() + 1);
        sb.append("[");
        sb.append(string);
        sb.append(strConcat);
        sb.append("]");
        return sb.toString();
    }
}
