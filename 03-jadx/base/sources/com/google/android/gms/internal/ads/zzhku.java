package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import javax.annotation.Nullable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public abstract class zzhku {
    private final zzhzy zza;
    private final Class zzb;

    /* synthetic */ zzhku(zzhzy zzhzyVar, Class cls, byte[] bArr) {
        this.zza = zzhzyVar;
        this.zzb = cls;
    }

    public static zzhku zzd(zzhkt zzhktVar, zzhzy zzhzyVar, Class cls) {
        return new zzhks(zzhzyVar, cls, zzhktVar);
    }

    public abstract zzhco zza(zzhmv zzhmvVar, @Nullable zzhdi zzhdiVar) throws GeneralSecurityException;

    public final zzhzy zzb() {
        return this.zza;
    }

    public final Class zzc() {
        return this.zzb;
    }
}
