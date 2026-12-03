package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhvp {
    public static final zzhvp zza = new zzhvp("SHA256");
    public static final zzhvp zzb = new zzhvp("SHA384");
    public static final zzhvp zzc = new zzhvp("SHA512");
    private final String zzd;

    private zzhvp(String str) {
        this.zzd = str;
    }

    public final String toString() {
        return this.zzd;
    }
}
