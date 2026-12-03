package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public abstract class zzhmc {
    private final Class zza;
    private final Class zzb;

    /* synthetic */ zzhmc(Class cls, Class cls2, byte[] bArr) {
        this.zza = cls;
        this.zzb = cls2;
    }

    public static zzhmc zzd(zzhmb zzhmbVar, Class cls, Class cls2) {
        return new zzhma(cls, cls2, zzhmbVar);
    }

    public abstract zzhmv zza(zzhde zzhdeVar) throws GeneralSecurityException;

    public final Class zzb() {
        return this.zza;
    }

    public final Class zzc() {
        return this.zzb;
    }
}
