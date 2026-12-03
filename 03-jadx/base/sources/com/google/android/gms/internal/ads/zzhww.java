package com.google.android.gms.internal.ads;

import java.math.BigInteger;
import java.security.GeneralSecurityException;
import java.security.spec.ECPoint;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhww {
    public static final /* synthetic */ int zza = 0;
    private static final zzhzy zzb;
    private static final zzhzy zzc;
    private static final zzhmc zzd;
    private static final zzhlz zze;
    private static final zzhkx zzf;
    private static final zzhku zzg;
    private static final zzhkx zzh;
    private static final zzhku zzi;

    static {
        zzhzy zzhzyVarZza = zzhnc.zza("type.googleapis.com/google.crypto.tink.EcdsaPrivateKey");
        zzb = zzhzyVarZza;
        zzhzy zzhzyVarZza2 = zzhnc.zza("type.googleapis.com/google.crypto.tink.EcdsaPublicKey");
        zzc = zzhzyVarZza2;
        zzd = zzhmc.zzd(zzhwv.zza, zzhtv.class, zzhmr.class);
        zze = zzhlz.zzd(zzhwq.zza, zzhzyVarZza, zzhmr.class);
        zzf = zzhkx.zzd(zzhwr.zza, zzhtz.class, zzhmq.class);
        zzg = zzhku.zzd(zzhws.zza, zzhzyVarZza2, zzhmq.class);
        zzh = zzhkx.zzd(zzhwt.zza, zzhtx.class, zzhmq.class);
        zzi = zzhku.zzd(zzhwu.zza, zzhzyVarZza, zzhmq.class);
    }

    public static void zza(zzhlv zzhlvVar) throws GeneralSecurityException {
        zzhlvVar.zzd(zzd);
        zzhlvVar.zze(zze);
        zzhlvVar.zzb(zzf);
        zzhlvVar.zzc(zzg);
        zzhlvVar.zzb(zzh);
        zzhlvVar.zzc(zzi);
    }

    static /* synthetic */ zzhmr zzb(zzhtv zzhtvVar) {
        zzhrt zzhrtVarZze = zzhru.zze();
        zzhrtVarZze.zza("type.googleapis.com/google.crypto.tink.EcdsaPrivateKey");
        zzhqs zzhqsVarZzc = zzhqt.zzc();
        zzhqsVarZzc.zza(zzl(zzhtvVar));
        zzhrtVarZze.zzb(((zzhqt) zzhqsVarZzc.zzbu()).zzaM());
        zzhrtVarZze.zzc(zzh(zzhtvVar.zzf()));
        return zzhmr.zza((zzhru) zzhrtVarZze.zzbu());
    }

    static /* synthetic */ zzhtv zzc(zzhmr zzhmrVar) throws GeneralSecurityException {
        if (!zzhmrVar.zzc().zza().equals("type.googleapis.com/google.crypto.tink.EcdsaPrivateKey")) {
            String strZza = zzhmrVar.zzc().zza();
            String.valueOf(strZza);
            throw new IllegalArgumentException("Wrong type URL in call to EcdsaProtoSerialization.parseParameters: ".concat(String.valueOf(strZza)));
        }
        try {
            zzhqt zzhqtVarZzb = zzhqt.zzb(zzhmrVar.zzc().zzb(), zzicn.zza());
            zzhtq zzhtqVarZzb = zzhtv.zzb();
            zzhtqVarZzb.zzc(zzi(zzhqtVarZzb.zza().zza()));
            zzhtqVarZzb.zza(zzo(zzhqtVarZzb.zza().zzh()));
            zzhtqVarZzb.zzb(zzn(zzhqtVarZzb.zza().zzg()));
            zzhtqVarZzb.zzd(zzj(zzhmrVar.zzc().zzc()));
            return zzhtqVarZzb.zze();
        } catch (zzids e) {
            throw new GeneralSecurityException("Parsing EcdsaParameters failed: ", e);
        }
    }

    static /* synthetic */ zzhtz zze(zzhmq zzhmqVar, zzhdi zzhdiVar) throws GeneralSecurityException {
        if (!zzhmqVar.zzg().equals("type.googleapis.com/google.crypto.tink.EcdsaPublicKey")) {
            String strZzg = zzhmqVar.zzg();
            String.valueOf(strZzg);
            throw new IllegalArgumentException("Wrong type URL in call to EcdsaProtoSerialization.parsePublicKey: ".concat(String.valueOf(strZzg)));
        }
        try {
            zzhqz zzhqzVarZze = zzhqz.zze(zzhmqVar.zzb(), zzicn.zza());
            if (zzhqzVarZze.zza() != 0) {
                throw new GeneralSecurityException("Only version 0 keys are accepted");
            }
            zzhtq zzhtqVarZzb = zzhtv.zzb();
            zzhtqVarZzb.zzc(zzi(zzhqzVarZze.zzb().zza()));
            zzhtqVarZzb.zza(zzo(zzhqzVarZze.zzb().zzh()));
            zzhtqVarZzb.zzb(zzn(zzhqzVarZze.zzb().zzg()));
            zzhtqVarZzb.zzd(zzj(zzhmqVar.zzd()));
            zzhtv zzhtvVarZze = zzhtqVarZzb.zze();
            zzhty zzhtyVarZzc = zzhtz.zzc();
            zzhtyVarZzc.zza(zzhtvVarZze);
            zzhtyVarZzc.zzb(new ECPoint(new BigInteger(1, zzhqzVarZze.zzc().zzz()), new BigInteger(1, zzhqzVarZze.zzd().zzz())));
            zzhtyVarZzc.zzc(zzhmqVar.zze());
            return zzhtyVarZzc.zzd();
        } catch (zzids | IllegalArgumentException unused) {
            throw new GeneralSecurityException("Parsing EcdsaPublicKey failed");
        }
    }

    static /* synthetic */ zzhmq zzf(zzhtx zzhtxVar, zzhdi zzhdiVar) throws GeneralSecurityException {
        int iZzk = zzk(zzhtxVar.zzd().zzd());
        zzhqw zzhqwVarZze = zzhqx.zze();
        zzhqwVarZze.zza(zzm(zzhtxVar.zze()));
        byte[] bArrZzb = zzhjv.zzb(zzhtxVar.zzf().zzb(zzhdiVar), iZzk);
        zzibz zzibzVar = zzibz.zza;
        zzhqwVarZze.zzb(zzibz.zzs(bArrZzb, 0, bArrZzb.length));
        return zzhmq.zza("type.googleapis.com/google.crypto.tink.EcdsaPrivateKey", ((zzhqx) zzhqwVarZze.zzbu()).zzaM(), zzhrq.ASYMMETRIC_PRIVATE, zzh(zzhtxVar.zzd().zzf()), zzhtxVar.zze().zzb());
    }

    static /* synthetic */ zzhtx zzg(zzhmq zzhmqVar, zzhdi zzhdiVar) throws GeneralSecurityException {
        if (!zzhmqVar.zzg().equals("type.googleapis.com/google.crypto.tink.EcdsaPrivateKey")) {
            String strZzg = zzhmqVar.zzg();
            String.valueOf(strZzg);
            throw new IllegalArgumentException("Wrong type URL in call to EcdsaProtoSerialization.parsePrivateKey: ".concat(String.valueOf(strZzg)));
        }
        try {
            zzhqx zzhqxVarZzd = zzhqx.zzd(zzhmqVar.zzb(), zzicn.zza());
            if (zzhqxVarZzd.zza() != 0) {
                throw new GeneralSecurityException("Only version 0 keys are accepted");
            }
            zzhqz zzhqzVarZzb = zzhqxVarZzd.zzb();
            if (zzhqzVarZzb.zza() != 0) {
                throw new GeneralSecurityException("Only version 0 keys are accepted");
            }
            zzhtq zzhtqVarZzb = zzhtv.zzb();
            zzhtqVarZzb.zzc(zzi(zzhqzVarZzb.zzb().zza()));
            zzhtqVarZzb.zza(zzo(zzhqzVarZzb.zzb().zzh()));
            zzhtqVarZzb.zzb(zzn(zzhqzVarZzb.zzb().zzg()));
            zzhtqVarZzb.zzd(zzj(zzhmqVar.zzd()));
            zzhtv zzhtvVarZze = zzhtqVarZzb.zze();
            zzhty zzhtyVarZzc = zzhtz.zzc();
            zzhtyVarZzc.zza(zzhtvVarZze);
            zzhtyVarZzc.zzb(new ECPoint(new BigInteger(1, zzhqzVarZzb.zzc().zzz()), new BigInteger(1, zzhqzVarZzb.zzd().zzz())));
            zzhtyVarZzc.zzc(zzhmqVar.zze());
            zzhtz zzhtzVarZzd = zzhtyVarZzc.zzd();
            zzhtw zzhtwVarZzc = zzhtx.zzc();
            zzhtwVarZzc.zza(zzhtzVarZzd);
            zzhtwVarZzc.zzb(zzhzz.zza(new BigInteger(1, zzhqxVarZzd.zzc().zzz()), zzhdiVar));
            return zzhtwVarZzc.zzc();
        } catch (zzids | IllegalArgumentException unused) {
            throw new GeneralSecurityException("Parsing EcdsaPrivateKey failed");
        }
    }

    private static zzhsn zzh(zzhtu zzhtuVar) throws GeneralSecurityException {
        if (zzhtu.zza.equals(zzhtuVar)) {
            return zzhsn.TINK;
        }
        if (zzhtu.zzb.equals(zzhtuVar)) {
            return zzhsn.CRUNCHY;
        }
        if (zzhtu.zzd.equals(zzhtuVar)) {
            return zzhsn.RAW;
        }
        if (zzhtu.zzc.equals(zzhtuVar)) {
            return zzhsn.LEGACY;
        }
        throw new GeneralSecurityException("Unable to serialize variant: ".concat(zzhtuVar.toString()));
    }

    private static zzhts zzi(zzhri zzhriVar) throws GeneralSecurityException {
        int iOrdinal = zzhriVar.ordinal();
        if (iOrdinal == 2) {
            return zzhts.zzb;
        }
        if (iOrdinal == 3) {
            return zzhts.zza;
        }
        if (iOrdinal == 4) {
            return zzhts.zzc;
        }
        int iZza = zzhriVar.zza();
        StringBuilder sb = new StringBuilder(String.valueOf(iZza).length() + 26);
        sb.append("Unable to parse HashType: ");
        sb.append(iZza);
        throw new GeneralSecurityException(sb.toString());
    }

    private static zzhtu zzj(zzhsn zzhsnVar) throws GeneralSecurityException {
        int iOrdinal = zzhsnVar.ordinal();
        if (iOrdinal == 1) {
            return zzhtu.zza;
        }
        if (iOrdinal == 2) {
            return zzhtu.zzc;
        }
        if (iOrdinal == 3) {
            return zzhtu.zzd;
        }
        if (iOrdinal == 4) {
            return zzhtu.zzb;
        }
        int iZza = zzhsnVar.zza();
        StringBuilder sb = new StringBuilder(String.valueOf(iZza).length() + 34);
        sb.append("Unable to parse OutputPrefixType: ");
        sb.append(iZza);
        throw new GeneralSecurityException(sb.toString());
    }

    private static int zzk(zzhtr zzhtrVar) throws GeneralSecurityException {
        if (zzhtr.zza.equals(zzhtrVar)) {
            return 33;
        }
        if (zzhtr.zzb.equals(zzhtrVar)) {
            return 49;
        }
        if (zzhtr.zzc.equals(zzhtrVar)) {
            return 67;
        }
        throw new GeneralSecurityException("Unable to serialize CurveType ".concat(zzhtrVar.toString()));
    }

    private static zzhqv zzl(zzhtv zzhtvVar) throws GeneralSecurityException {
        zzhri zzhriVar;
        int i;
        zzhqu zzhquVarZzb = zzhqv.zzb();
        zzhts zzhtsVarZze = zzhtvVar.zze();
        if (zzhts.zza.equals(zzhtsVarZze)) {
            zzhriVar = zzhri.SHA256;
        } else if (zzhts.zzb.equals(zzhtsVarZze)) {
            zzhriVar = zzhri.SHA384;
        } else {
            if (!zzhts.zzc.equals(zzhtsVarZze)) {
                throw new GeneralSecurityException("Unable to serialize HashType ".concat(zzhtsVarZze.toString()));
            }
            zzhriVar = zzhri.SHA512;
        }
        zzhquVarZzb.zza(zzhriVar);
        zzhtr zzhtrVarZzd = zzhtvVar.zzd();
        int i2 = 4;
        if (zzhtr.zza.equals(zzhtrVarZzd)) {
            i = 4;
        } else if (zzhtr.zzb.equals(zzhtrVarZzd)) {
            i = 5;
        } else {
            if (!zzhtr.zzc.equals(zzhtrVarZzd)) {
                throw new GeneralSecurityException("Unable to serialize CurveType ".concat(zzhtrVarZzd.toString()));
            }
            i = 6;
        }
        zzhquVarZzb.zzb(i);
        zzhtt zzhttVarZzc = zzhtvVar.zzc();
        if (zzhtt.zza.equals(zzhttVarZzc)) {
            i2 = 3;
        } else if (!zzhtt.zzb.equals(zzhttVarZzc)) {
            throw new GeneralSecurityException("Unable to serialize SignatureEncoding ".concat(zzhttVarZzc.toString()));
        }
        zzhquVarZzb.zzc(i2);
        return (zzhqv) zzhquVarZzb.zzbu();
    }

    private static zzhqz zzm(zzhtz zzhtzVar) throws GeneralSecurityException {
        int iZzk = zzk(zzhtzVar.zzf().zzd());
        ECPoint eCPointZzd = zzhtzVar.zzd();
        zzhqy zzhqyVarZzg = zzhqz.zzg();
        zzhqyVarZzg.zza(zzl(zzhtzVar.zzf()));
        byte[] bArrZzb = zzhjv.zzb(eCPointZzd.getAffineX(), iZzk);
        zzibz zzibzVar = zzibz.zza;
        zzhqyVarZzg.zzb(zzibz.zzs(bArrZzb, 0, bArrZzb.length));
        byte[] bArrZzb2 = zzhjv.zzb(eCPointZzd.getAffineY(), iZzk);
        zzhqyVarZzg.zzc(zzibz.zzs(bArrZzb2, 0, bArrZzb2.length));
        return (zzhqz) zzhqyVarZzg.zzbu();
    }

    private static zzhtr zzn(int i) throws GeneralSecurityException {
        int i2 = i - 2;
        if (i2 == 2) {
            return zzhtr.zza;
        }
        if (i2 == 3) {
            return zzhtr.zzb;
        }
        if (i2 == 4) {
            return zzhtr.zzc;
        }
        int iZza = zzhrh.zza(i);
        StringBuilder sb = new StringBuilder(String.valueOf(iZza).length() + 35);
        sb.append("Unable to parse EllipticCurveType: ");
        sb.append(iZza);
        throw new GeneralSecurityException(sb.toString());
    }

    private static zzhtt zzo(int i) throws GeneralSecurityException {
        int i2 = i - 2;
        if (i2 == 1) {
            return zzhtt.zza;
        }
        if (i2 == 2) {
            return zzhtt.zzb;
        }
        int iZza = zzhra.zza(i);
        StringBuilder sb = new StringBuilder(String.valueOf(iZza).length() + 40);
        sb.append("Unable to parse EcdsaSignatureEncoding: ");
        sb.append(iZza);
        throw new GeneralSecurityException(sb.toString());
    }
}
