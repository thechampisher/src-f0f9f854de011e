package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgso extends zzgsh {
    private final Object zza;

    zzgso(Object obj) {
        this.zza = obj;
    }

    public final boolean equals(Object obj) {
        if (obj instanceof zzgso) {
            return this.zza.equals(((zzgso) obj).zza);
        }
        return false;
    }

    public final int hashCode() {
        return this.zza.hashCode() + 1502476572;
    }

    public final String toString() {
        String string = this.zza.toString();
        StringBuilder sb = new StringBuilder(string.length() + 13);
        sb.append("Optional.of(");
        sb.append(string);
        sb.append(")");
        return sb.toString();
    }

    @Override // com.google.android.gms.internal.ads.zzgsh
    public final Object zza(Object obj) {
        return this.zza;
    }

    @Override // com.google.android.gms.internal.ads.zzgsh
    public final zzgsh zzb(zzgsa zzgsaVar) {
        Object objApply = zzgsaVar.apply(this.zza);
        zzgsj.zzk(objApply, "the Function passed to Optional.transform() must not return null.");
        return new zzgso(objApply);
    }
}
