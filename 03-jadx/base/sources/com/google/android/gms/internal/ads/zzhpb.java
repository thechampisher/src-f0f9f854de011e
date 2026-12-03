package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhpb implements zzhdd {
    private zzhpb(zzhdd zzhddVar, zzhsn zzhsnVar, byte[] bArr) {
    }

    public static zzhdd zza(zzhld zzhldVar) throws GeneralSecurityException {
        byte[] bArrZzc;
        zzhmq zzhmqVarZzc = zzhldVar.zzc(zzhcm.zza());
        zzhdd zzhddVar = (zzhdd) zzhkr.zza().zzc(zzhmqVarZzc.zzg(), zzhdd.class).zza(zzhmqVarZzc.zzb());
        zzhsn zzhsnVarZzd = zzhmqVarZzc.zzd();
        int iOrdinal = zzhsnVarZzd.ordinal();
        if (iOrdinal == 1) {
            bArrZzc = zzhlw.zzb(zzhldVar.zzb().intValue()).zzc();
        } else if (iOrdinal == 2) {
            bArrZzc = zzhlw.zza(zzhldVar.zzb().intValue()).zzc();
        } else if (iOrdinal != 3) {
            if (iOrdinal != 4) {
                throw new GeneralSecurityException("unknown output prefix type");
            }
            bArrZzc = zzhlw.zza(zzhldVar.zzb().intValue()).zzc();
        } else {
            bArrZzc = zzhlw.zza.zzc();
        }
        return new zzhpb(zzhddVar, zzhsnVarZzd, bArrZzc);
    }
}
