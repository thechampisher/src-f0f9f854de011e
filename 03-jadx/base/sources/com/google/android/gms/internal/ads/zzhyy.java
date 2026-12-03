package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import java.security.Provider;
import java.security.Security;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhyy {
    public static final zzhyy zza = new zzhyy(new zzhyz());
    public static final zzhyy zzb = new zzhyy(new zzhzd());
    public static final zzhyy zzc = new zzhyy(new zzhzf());
    public static final zzhyy zzd = new zzhyy(new zzhze());
    public static final zzhyy zze;
    public static final zzhyy zzf;
    private final zzhyx zzg;

    static {
        new zzhyy(new zzhza());
        zze = new zzhyy(new zzhzc());
        zzf = new zzhyy(new zzhzb());
    }

    public zzhyy(zzhzg zzhzgVar) {
        this.zzg = !zzhjt.zza() ? "The Android Project".equals(System.getProperty("java.vendor")) ? new zzhyu(zzhzgVar, null) : new zzhyv(zzhzgVar, null) : new zzhyw(zzhzgVar, null);
    }

    public static List zza(String... strArr) {
        ArrayList arrayList = new ArrayList();
        for (String str : strArr) {
            Provider provider = Security.getProvider(str);
            if (provider != null) {
                arrayList.add(provider);
            }
        }
        return arrayList;
    }

    public final Object zzb(String str) throws GeneralSecurityException {
        return this.zzg.zza(str);
    }
}
