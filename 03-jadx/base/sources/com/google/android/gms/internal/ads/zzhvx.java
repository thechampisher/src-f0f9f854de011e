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
final /* synthetic */ class zzhvx implements zzhkq {
    static final /* synthetic */ zzhvx zza = new zzhvx();

    private /* synthetic */ zzhvx() {
    }

    @Override // com.google.android.gms.internal.ads.zzhkq
    public final /* synthetic */ zzhco zza(zzhde zzhdeVar, Integer num) throws GeneralSecurityException {
        zzhvr zzhvrVar = (zzhvr) zzhdeVar;
        int i = zzhvz.zza;
        KeyPairGenerator keyPairGenerator = (KeyPairGenerator) zzhyy.zze.zzb("RSA");
        keyPairGenerator.initialize(new RSAKeyGenParameterSpec(zzhvrVar.zzc(), new BigInteger(1, zzhvrVar.zzd().toByteArray())));
        KeyPair keyPairGenerateKeyPair = keyPairGenerator.generateKeyPair();
        RSAPublicKey rSAPublicKey = (RSAPublicKey) keyPairGenerateKeyPair.getPublic();
        RSAPrivateCrtKey rSAPrivateCrtKey = (RSAPrivateCrtKey) keyPairGenerateKeyPair.getPrivate();
        zzhvu zzhvuVar = new zzhvu(null);
        zzhvuVar.zza(zzhvrVar);
        zzhvuVar.zzb(rSAPublicKey.getModulus());
        zzhvuVar.zzc(num);
        zzhvv zzhvvVarZzd = zzhvuVar.zzd();
        zzhvs zzhvsVar = new zzhvs(null);
        zzhvsVar.zza(zzhvvVarZzd);
        zzhvsVar.zzb(zzhzz.zza(rSAPrivateCrtKey.getPrimeP(), zzhcm.zza()), zzhzz.zza(rSAPrivateCrtKey.getPrimeQ(), zzhcm.zza()));
        zzhvsVar.zzc(zzhzz.zza(rSAPrivateCrtKey.getPrivateExponent(), zzhcm.zza()));
        zzhvsVar.zzd(zzhzz.zza(rSAPrivateCrtKey.getPrimeExponentP(), zzhcm.zza()), zzhzz.zza(rSAPrivateCrtKey.getPrimeExponentQ(), zzhcm.zza()));
        zzhvsVar.zze(zzhzz.zza(rSAPrivateCrtKey.getCrtCoefficient(), zzhcm.zza()));
        return zzhvsVar.zzf();
    }
}
