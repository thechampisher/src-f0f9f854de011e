package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public abstract class zzhlz {
    private final zzhzy zza;
    private final Class zzb;

    /* synthetic */ zzhlz(zzhzy zzhzyVar, Class cls, byte[] bArr) {
        this.zza = zzhzyVar;
        this.zzb = cls;
    }

    public static zzhlz zzd(zzhly zzhlyVar, zzhzy zzhzyVar, Class cls) {
        return new zzhlx(zzhzyVar, cls, zzhlyVar);
    }

    public abstract zzhde zza(zzhmv zzhmvVar) throws GeneralSecurityException;

    public final zzhzy zzb() {
        return this.zza;
    }

    public final Class zzc() {
        return this.zzb;
    }
}
