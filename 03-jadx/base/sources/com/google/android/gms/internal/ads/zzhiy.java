package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import java.util.Arrays;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhiy implements zzhch {
    private final zzhch zza;
    private final byte[] zzb;

    private zzhiy(zzhch zzhchVar, byte[] bArr) {
        this.zza = zzhchVar;
        int length = bArr.length;
        if (length != 0 && length != 5) {
            throw new IllegalArgumentException("identifier has an invalid length");
        }
        this.zzb = bArr;
    }

    public static zzhch zzb(zzhld zzhldVar) throws GeneralSecurityException {
        byte[] bArrZzc;
        zzhmq zzhmqVarZzc = zzhldVar.zzc(zzhcm.zza());
        zzhch zzhchVar = (zzhch) zzhkr.zza().zzc(zzhmqVarZzc.zzg(), zzhch.class).zza(zzhmqVarZzc.zzb());
        zzhsn zzhsnVarZzd = zzhmqVarZzc.zzd();
        int iOrdinal = zzhsnVarZzd.ordinal();
        if (iOrdinal == 1) {
            bArrZzc = zzhlw.zzb(zzhldVar.zzb().intValue()).zzc();
        } else if (iOrdinal == 2) {
            bArrZzc = zzhlw.zza(zzhldVar.zzb().intValue()).zzc();
        } else if (iOrdinal != 3) {
            if (iOrdinal != 4) {
                String strValueOf = String.valueOf(zzhsnVarZzd);
                String.valueOf(strValueOf);
                throw new GeneralSecurityException("unknown output prefix type ".concat(String.valueOf(strValueOf)));
            }
            bArrZzc = zzhlw.zza(zzhldVar.zzb().intValue()).zzc();
        } else {
            bArrZzc = zzhlw.zza.zzc();
        }
        return new zzhiy(zzhchVar, bArrZzc);
    }

    public static zzhch zzc(zzhch zzhchVar, zzhzy zzhzyVar) {
        return new zzhiy(zzhchVar, zzhzyVar.zzc());
    }

    @Override // com.google.android.gms.internal.ads.zzhch
    public final byte[] zza(byte[] bArr, byte[] bArr2) throws GeneralSecurityException {
        byte[] bArr3 = this.zzb;
        if (bArr3.length == 0) {
            return this.zza.zza(bArr, bArr2);
        }
        if (zzhnc.zze(bArr3, bArr)) {
            return this.zza.zza(Arrays.copyOfRange(bArr, 5, bArr.length), bArr2);
        }
        throw new GeneralSecurityException("wrong prefix");
    }
}
