package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import java.security.KeyPair;
import java.security.KeyPairGenerator;
import java.security.interfaces.ECPrivateKey;
import java.security.interfaces.ECPublicKey;
import java.security.spec.ECParameterSpec;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final /* synthetic */ class zzhub implements zzhkq {
    static final /* synthetic */ zzhub zza = new zzhub();

    private /* synthetic */ zzhub() {
    }

    @Override // com.google.android.gms.internal.ads.zzhkq
    public final /* synthetic */ zzhco zza(zzhde zzhdeVar, Integer num) throws GeneralSecurityException {
        zzhtv zzhtvVar = (zzhtv) zzhdeVar;
        int i = zzhud.zza;
        ECParameterSpec eCParameterSpecZza = zzhtvVar.zzd().zza();
        KeyPairGenerator keyPairGenerator = (KeyPairGenerator) zzhyy.zze.zzb("EC");
        keyPairGenerator.initialize(eCParameterSpecZza);
        KeyPair keyPairGenerateKeyPair = keyPairGenerator.generateKeyPair();
        ECPublicKey eCPublicKey = (ECPublicKey) keyPairGenerateKeyPair.getPublic();
        ECPrivateKey eCPrivateKey = (ECPrivateKey) keyPairGenerateKeyPair.getPrivate();
        zzhty zzhtyVar = new zzhty(null);
        zzhtyVar.zza(zzhtvVar);
        zzhtyVar.zzc(num);
        zzhtyVar.zzb(eCPublicKey.getW());
        zzhtz zzhtzVarZzd = zzhtyVar.zzd();
        zzhtw zzhtwVar = new zzhtw(null);
        zzhtwVar.zza(zzhtzVarZzd);
        zzhtwVar.zzb(zzhzz.zza(eCPrivateKey.getS(), zzhcm.zza()));
        return zzhtwVar.zzc();
    }
}
