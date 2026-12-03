package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import java.util.Arrays;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhxj implements zzhdh {
    private final zzhdh zza;
    private final byte[] zzb;
    private final byte[] zzc;

    private zzhxj(zzhdh zzhdhVar, byte[] bArr, byte[] bArr2) {
        this.zza = zzhdhVar;
        this.zzb = bArr;
        this.zzc = bArr2;
    }

    public static zzhdh zzb(zzhld zzhldVar) throws GeneralSecurityException {
        zzhmq zzhmqVarZzc = zzhldVar.zzc(zzhcm.zza());
        return new zzhxj((zzhdh) zzhkr.zza().zzc(zzhmqVarZzc.zzg(), zzhdh.class).zza(zzhmqVarZzc.zzb()), zzc(zzhmqVarZzc), zzd(zzhmqVarZzc));
    }

    static byte[] zzc(zzhmq zzhmqVar) throws GeneralSecurityException {
        int iOrdinal = zzhmqVar.zzd().ordinal();
        if (iOrdinal == 1) {
            return zzhlw.zzb(zzhmqVar.zze().intValue()).zzc();
        }
        if (iOrdinal != 2) {
            if (iOrdinal == 3) {
                return zzhlw.zza.zzc();
            }
            if (iOrdinal != 4) {
                throw new GeneralSecurityException("unknown output prefix type");
            }
        }
        return zzhlw.zza(zzhmqVar.zze().intValue()).zzc();
    }

    static byte[] zzd(zzhmq zzhmqVar) {
        return zzhmqVar.zzd().equals(zzhsn.LEGACY) ? new byte[]{0} : new byte[0];
    }

    @Override // com.google.android.gms.internal.ads.zzhdh
    public final void zza(byte[] bArr, byte[] bArr2) throws GeneralSecurityException {
        byte[] bArr3 = this.zzb;
        int length = bArr3.length;
        if (length == 0 && this.zzc.length == 0) {
            this.zza.zza(bArr, bArr2);
            return;
        }
        if (!zzhnc.zze(bArr3, bArr)) {
            throw new GeneralSecurityException("Invalid signature (output prefix mismatch)");
        }
        byte[] bArr4 = this.zzc;
        if (bArr4.length != 0) {
            bArr2 = zzhyk.zza(bArr2, bArr4);
        }
        this.zza.zza(Arrays.copyOfRange(bArr, length, bArr.length), bArr2);
    }
}
