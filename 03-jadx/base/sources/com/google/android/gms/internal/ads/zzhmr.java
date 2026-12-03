package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhmr implements zzhmv {
    private final zzhzy zza;
    private final zzhru zzb;

    private zzhmr(zzhru zzhruVar, zzhzy zzhzyVar) {
        this.zzb = zzhruVar;
        this.zza = zzhzyVar;
    }

    public static zzhmr zza(zzhru zzhruVar) {
        return new zzhmr(zzhruVar, zzhnc.zza(zzhruVar.zza()));
    }

    public static zzhmr zzb(zzhru zzhruVar) throws GeneralSecurityException {
        return new zzhmr(zzhruVar, zzhnc.zzb(zzhruVar.zza()));
    }

    public final zzhru zzc() {
        return this.zzb;
    }

    @Override // com.google.android.gms.internal.ads.zzhmv
    public final zzhzy zzf() {
        return this.zza;
    }
}
