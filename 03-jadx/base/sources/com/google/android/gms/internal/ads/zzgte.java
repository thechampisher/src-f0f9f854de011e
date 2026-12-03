package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgte implements zzgtb {
    private static final zzgtb zzb = zzgtd.zza;
    private final zzgti zza = new zzgti();
    private volatile zzgtb zzc;
    private Object zzd;

    zzgte(zzgtb zzgtbVar) {
        this.zzc = zzgtbVar;
    }

    public final String toString() {
        Object string = this.zzc;
        if (string == zzb) {
            String strValueOf = String.valueOf(this.zzd);
            StringBuilder sb = new StringBuilder(String.valueOf(strValueOf).length() + 25);
            sb.append("<supplier that returned ");
            sb.append(strValueOf);
            sb.append(">");
            string = sb.toString();
        }
        String strValueOf2 = String.valueOf(string);
        StringBuilder sb2 = new StringBuilder(String.valueOf(strValueOf2).length() + 19);
        sb2.append("Suppliers.memoize(");
        sb2.append(strValueOf2);
        sb2.append(")");
        return sb2.toString();
    }

    @Override // com.google.android.gms.internal.ads.zzgtb
    public final Object zza() {
        zzgtb zzgtbVar = this.zzc;
        zzgtb zzgtbVar2 = zzb;
        if (zzgtbVar != zzgtbVar2) {
            synchronized (this.zza) {
                if (this.zzc != zzgtbVar2) {
                    Object objZza = this.zzc.zza();
                    this.zzd = objZza;
                    this.zzc = zzgtbVar2;
                    return objZza;
                }
            }
        }
        return this.zzd;
    }
}
