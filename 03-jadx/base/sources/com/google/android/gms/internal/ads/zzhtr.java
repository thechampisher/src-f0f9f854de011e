package com.google.android.gms.internal.ads;

import java.security.spec.ECParameterSpec;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhtr {
    public static final zzhtr zza = new zzhtr("NIST_P256", zzhkh.zza);
    public static final zzhtr zzb = new zzhtr("NIST_P384", zzhkh.zzb);
    public static final zzhtr zzc = new zzhtr("NIST_P521", zzhkh.zzc);
    private final String zzd;
    private final ECParameterSpec zze;

    private zzhtr(String str, ECParameterSpec eCParameterSpec) {
        this.zzd = str;
        this.zze = eCParameterSpec;
    }

    public final String toString() {
        return this.zzd;
    }

    public final ECParameterSpec zza() {
        return this.zze;
    }
}
