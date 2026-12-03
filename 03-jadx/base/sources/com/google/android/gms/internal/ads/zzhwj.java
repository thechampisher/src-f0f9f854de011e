package com.google.android.gms.internal.ads;

import java.math.BigInteger;
import java.security.GeneralSecurityException;
import java.security.KeyPair;
import java.security.KeyPairGenerator;
import java.security.interfaces.RSAPrivateCrtKey;
import java.security.interfaces.RSAPublicKey;
import java.security.spec.RSAKeyGenParameterSpec;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final /* synthetic */ class zzhwj implements zzhkq {
    static final /* synthetic */ zzhwj zza = new zzhwj();

    private /* synthetic */ zzhwj() {
    }

    @Override // com.google.android.gms.internal.ads.zzhkq
    public final /* synthetic */ zzhco zza(zzhde zzhdeVar, Integer num) throws GeneralSecurityException {
        zzhwd zzhwdVar = (zzhwd) zzhdeVar;
        int i = zzhwl.zza;
        KeyPairGenerator keyPairGenerator = (KeyPairGenerator) zzhyy.zze.zzb("RSA");
        keyPairGenerator.initialize(new RSAKeyGenParameterSpec(zzhwdVar.zzc(), new BigInteger(1, zzhwdVar.zzd().toByteArray())));
        KeyPair keyPairGenerateKeyPair = keyPairGenerator.generateKeyPair();
        RSAPublicKey rSAPublicKey = (RSAPublicKey) keyPairGenerateKeyPair.getPublic();
        RSAPrivateCrtKey rSAPrivateCrtKey = (RSAPrivateCrtKey) keyPairGenerateKeyPair.getPrivate();
        zzhwg zzhwgVar = new zzhwg(null);
        zzhwgVar.zza(zzhwdVar);
        zzhwgVar.zzb(rSAPublicKey.getModulus());
        zzhwgVar.zzc(num);
        zzhwh zzhwhVarZzd = zzhwgVar.zzd();
        zzhwe zzhweVar = new zzhwe(null);
        zzhweVar.zza(zzhwhVarZzd);
        zzhweVar.zzb(zzhzz.zza(rSAPrivateCrtKey.getPrimeP(), zzhcm.zza()), zzhzz.zza(rSAPrivateCrtKey.getPrimeQ(), zzhcm.zza()));
        zzhweVar.zzc(zzhzz.zza(rSAPrivateCrtKey.getPrivateExponent(), zzhcm.zza()));
        zzhweVar.zzd(zzhzz.zza(rSAPrivateCrtKey.getPrimeExponentP(), zzhcm.zza()), zzhzz.zza(rSAPrivateCrtKey.getPrimeExponentQ(), zzhcm.zza()));
        zzhweVar.zze(zzhzz.zza(rSAPrivateCrtKey.getCrtCoefficient(), zzhcm.zza()));
        return zzhweVar.zzf();
    }
}
