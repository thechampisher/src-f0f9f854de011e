package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import javax.annotation.Nullable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhld extends zzhco {
    private final zzhmq zza;

    public zzhld(zzhmq zzhmqVar, @Nullable zzhdi zzhdiVar) throws GeneralSecurityException {
        zze(zzhmqVar, zzhdiVar);
        this.zza = zzhmqVar;
    }

    private static void zze(zzhmq zzhmqVar, @Nullable zzhdi zzhdiVar) throws GeneralSecurityException {
        int i = zzhlb.zzb[zzhmqVar.zzc().ordinal()];
    }

    @Override // com.google.android.gms.internal.ads.zzhco
    public final zzhde zza() {
        zzhmq zzhmqVar = this.zza;
        return new zzhlc(zzhmqVar.zzg(), zzhmqVar.zzd(), null);
    }

    @Override // com.google.android.gms.internal.ads.zzhco
    @Nullable
    public final Integer zzb() {
        return this.zza.zze();
    }

    public final zzhmq zzc(@Nullable zzhdi zzhdiVar) throws GeneralSecurityException {
        zzhmq zzhmqVar = this.zza;
        zze(zzhmqVar, zzhdiVar);
        return zzhmqVar;
    }

    public final zzhzy zzd() throws GeneralSecurityException {
        zzhmq zzhmqVar = this.zza;
        if (zzhmqVar.zzd().equals(zzhsn.RAW)) {
            return zzhzy.zza(new byte[0]);
        }
        if (zzhmqVar.zzd().equals(zzhsn.TINK)) {
            return zzhlw.zzb(zzhmqVar.zze().intValue());
        }
        if (zzhmqVar.zzd().equals(zzhsn.LEGACY) || zzhmqVar.zzd().equals(zzhsn.CRUNCHY)) {
            return zzhlw.zza(zzhmqVar.zze().intValue());
        }
        throw new GeneralSecurityException("Unknown output prefix type");
    }
}
