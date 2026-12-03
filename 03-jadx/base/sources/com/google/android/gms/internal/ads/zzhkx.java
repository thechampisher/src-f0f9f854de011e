package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import javax.annotation.Nullable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public abstract class zzhkx {
    private final Class zza;
    private final Class zzb;

    /* synthetic */ zzhkx(Class cls, Class cls2, byte[] bArr) {
        this.zza = cls;
        this.zzb = cls2;
    }

    public static zzhkx zzd(zzhkw zzhkwVar, Class cls, Class cls2) {
        return new zzhkv(cls, cls2, zzhkwVar);
    }

    public abstract zzhmv zza(zzhco zzhcoVar, @Nullable zzhdi zzhdiVar) throws GeneralSecurityException;

    public final Class zzb() {
        return this.zza;
    }

    public final Class zzc() {
        return this.zzb;
    }
}
