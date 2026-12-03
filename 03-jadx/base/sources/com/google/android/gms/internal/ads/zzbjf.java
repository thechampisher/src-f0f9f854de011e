package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public class zzbjf {
    private final String zza;
    private final Object zzb;
    private final int zzc;

    protected zzbjf(String str, Object obj, int i) {
        this.zza = str;
        this.zzb = obj;
        this.zzc = i;
    }

    public static zzbjf zza(String str, boolean z) {
        return new zzbjf(str, Boolean.valueOf(z), 1);
    }

    public static zzbjf zzb(String str, long j) {
        return new zzbjf(str, Long.valueOf(j), 2);
    }

    public static zzbjf zzc(String str, double d) {
        return new zzbjf(str, Double.valueOf(d), 3);
    }

    public static zzbjf zzd(String str, String str2) {
        return new zzbjf("gad:dynamite_module:experiment_id", "", 4);
    }

    public final Object zze() {
        zzbkl zzbklVarZza = zzbkn.zza();
        if (zzbklVarZza == null) {
            if (zzbkn.zzb() != null) {
                zzbkn.zzb().zza();
            }
            return this.zzb;
        }
        int i = this.zzc - 1;
        if (i == 0) {
            return zzbklVarZza.zza(this.zza, ((Boolean) this.zzb).booleanValue());
        }
        if (i != 1) {
            return i != 2 ? zzbklVarZza.zzd(this.zza, (String) this.zzb) : zzbklVarZza.zzc(this.zza, ((Double) this.zzb).doubleValue());
        }
        return zzbklVarZza.zzb(this.zza, ((Long) this.zzb).longValue());
    }
}
