package com.google.android.gms.internal.ads;

import java.math.BigInteger;
import java.security.GeneralSecurityException;
import java.security.spec.ECPoint;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhtw {
    private zzhtz zza = null;
    private zzhzz zzb = null;

    private zzhtw() {
    }

    /* synthetic */ zzhtw(byte[] bArr) {
    }

    public final zzhtw zza(zzhtz zzhtzVar) {
        this.zza = zzhtzVar;
        return this;
    }

    public final zzhtw zzb(zzhzz zzhzzVar) {
        this.zzb = zzhzzVar;
        return this;
    }

    public final zzhtx zzc() throws GeneralSecurityException {
        zzhtz zzhtzVar = this.zza;
        if (zzhtzVar == null) {
            throw new GeneralSecurityException("Cannot build without a ecdsa public key");
        }
        zzhzz zzhzzVar = this.zzb;
        if (zzhzzVar == null) {
            throw new GeneralSecurityException("Cannot build without a private value");
        }
        BigInteger bigIntegerZzb = zzhzzVar.zzb(zzhcm.zza());
        ECPoint eCPointZzd = zzhtzVar.zzd();
        zzhtr zzhtrVarZzd = zzhtzVar.zzf().zzd();
        BigInteger order = zzhtrVarZzd.zza().getOrder();
        if (bigIntegerZzb.signum() <= 0 || bigIntegerZzb.compareTo(order) >= 0) {
            throw new GeneralSecurityException("Invalid private value");
        }
        if (zzhkh.zzd(bigIntegerZzb, zzhtrVarZzd.zza()).equals(eCPointZzd)) {
            return new zzhtx(this.zza, this.zzb, null);
        }
        throw new GeneralSecurityException("Invalid private value");
    }
}
