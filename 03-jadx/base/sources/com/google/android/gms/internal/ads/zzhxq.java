package com.google.android.gms.internal.ads;

import java.math.BigInteger;
import java.security.GeneralSecurityException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhxq {
    public static final /* synthetic */ int zza = 0;
    private static final zzhzy zzb;
    private static final zzhzy zzc;
    private static final zzhmc zzd;
    private static final zzhlz zze;
    private static final zzhkx zzf;
    private static final zzhku zzg;
    private static final zzhkx zzh;
    private static final zzhku zzi;
    private static final zzhkj zzj;
    private static final zzhkj zzk;

    static {
        zzhzy zzhzyVarZza = zzhnc.zza("type.googleapis.com/google.crypto.tink.RsaSsaPkcs1PrivateKey");
        zzb = zzhzyVarZza;
        zzhzy zzhzyVarZza2 = zzhnc.zza("type.googleapis.com/google.crypto.tink.RsaSsaPkcs1PublicKey");
        zzc = zzhzyVarZza2;
        zzd = zzhmc.zzd(zzhxp.zza, zzhvr.class, zzhmr.class);
        zze = zzhlz.zzd(zzhxk.zza, zzhzyVarZza, zzhmr.class);
        zzf = zzhkx.zzd(zzhxl.zza, zzhvv.class, zzhmq.class);
        zzg = zzhku.zzd(zzhxm.zza, zzhzyVarZza2, zzhmq.class);
        zzh = zzhkx.zzd(zzhxn.zza, zzhvt.class, zzhmq.class);
        zzi = zzhku.zzd(zzhxo.zza, zzhzyVarZza, zzhmq.class);
        zzhki zzhkiVarZza = zzhkj.zza();
        zzhkiVarZza.zza(zzhsn.RAW, zzhvq.zzd);
        zzhkiVarZza.zza(zzhsn.TINK, zzhvq.zza);
        zzhkiVarZza.zza(zzhsn.CRUNCHY, zzhvq.zzb);
        zzhkiVarZza.zza(zzhsn.LEGACY, zzhvq.zzc);
        zzj = zzhkiVarZza.zzb();
        zzhki zzhkiVarZza2 = zzhkj.zza();
        zzhkiVarZza2.zza(zzhri.SHA256, zzhvp.zza);
        zzhkiVarZza2.zza(zzhri.SHA384, zzhvp.zzb);
        zzhkiVarZza2.zza(zzhri.SHA512, zzhvp.zzc);
        zzk = zzhkiVarZza2.zzb();
    }

    public static void zza(zzhlv zzhlvVar) throws GeneralSecurityException {
        zzhlvVar.zzd(zzd);
        zzhlvVar.zze(zze);
        zzhlvVar.zzb(zzf);
        zzhlvVar.zzc(zzg);
        zzhlvVar.zzb(zzh);
        zzhlvVar.zzc(zzi);
    }

    static /* synthetic */ zzhmr zzb(zzhvr zzhvrVar) {
        zzhrt zzhrtVarZze = zzhru.zze();
        zzhrtVarZze.zza("type.googleapis.com/google.crypto.tink.RsaSsaPkcs1PrivateKey");
        zzhsq zzhsqVarZze = zzhsr.zze();
        zzhsqVarZze.zza(zzh(zzhvrVar));
        zzhsqVarZze.zzb(zzhvrVar.zzc());
        byte[] bArrZza = zzhjv.zza(zzhvrVar.zzd());
        zzibz zzibzVar = zzibz.zza;
        zzhsqVarZze.zzc(zzibz.zzs(bArrZza, 0, bArrZza.length));
        zzhrtVarZze.zzb(((zzhsr) zzhsqVarZze.zzbu()).zzaM());
        zzhrtVarZze.zzc((zzhsn) zzj.zzb(zzhvrVar.zze()));
        return zzhmr.zza((zzhru) zzhrtVarZze.zzbu());
    }

    static /* synthetic */ zzhvr zzc(zzhmr zzhmrVar) throws GeneralSecurityException {
        if (!zzhmrVar.zzc().zza().equals("type.googleapis.com/google.crypto.tink.RsaSsaPkcs1PrivateKey")) {
            String strZza = zzhmrVar.zzc().zza();
            String.valueOf(strZza);
            throw new IllegalArgumentException("Wrong type URL in call to RsaSsaPkcs1ProtoSerialization.parseParameters: ".concat(String.valueOf(strZza)));
        }
        try {
            zzhsr zzhsrVarZzd = zzhsr.zzd(zzhmrVar.zzc().zzb(), zzicn.zza());
            zzhvo zzhvoVarZzb = zzhvr.zzb();
            zzhvoVarZzb.zzd((zzhvp) zzk.zzc(zzhsrVarZzd.zza().zza()));
            zzhvoVarZzb.zzb(new BigInteger(1, zzhsrVarZzd.zzc().zzz()));
            zzhvoVarZzb.zza(zzhsrVarZzd.zzb());
            zzhvoVarZzb.zzc((zzhvq) zzj.zzc(zzhmrVar.zzc().zzc()));
            return zzhvoVarZzb.zze();
        } catch (zzids e) {
            throw new GeneralSecurityException("Parsing RsaSsaPkcs1Parameters failed: ", e);
        }
    }

    static /* synthetic */ zzhvv zze(zzhmq zzhmqVar, zzhdi zzhdiVar) throws GeneralSecurityException {
        if (!zzhmqVar.zzg().equals("type.googleapis.com/google.crypto.tink.RsaSsaPkcs1PublicKey")) {
            String strZzg = zzhmqVar.zzg();
            String.valueOf(strZzg);
            throw new IllegalArgumentException("Wrong type URL in call to RsaSsaPkcs1ProtoSerialization.parsePublicKey: ".concat(String.valueOf(strZzg)));
        }
        try {
            zzhsx zzhsxVarZze = zzhsx.zze(zzhmqVar.zzb(), zzicn.zza());
            if (zzhsxVarZze.zza() != 0) {
                throw new GeneralSecurityException("Only version 0 keys are accepted");
            }
            BigInteger bigInteger = new BigInteger(1, zzhsxVarZze.zzc().zzz());
            int iBitLength = bigInteger.bitLength();
            zzhvo zzhvoVarZzb = zzhvr.zzb();
            zzhvoVarZzb.zzd((zzhvp) zzk.zzc(zzhsxVarZze.zzb().zza()));
            zzhvoVarZzb.zzb(new BigInteger(1, zzhsxVarZze.zzd().zzz()));
            zzhvoVarZzb.zza(iBitLength);
            zzhvoVarZzb.zzc((zzhvq) zzj.zzc(zzhmqVar.zzd()));
            zzhvr zzhvrVarZze = zzhvoVarZzb.zze();
            zzhvu zzhvuVarZzc = zzhvv.zzc();
            zzhvuVarZzc.zza(zzhvrVarZze);
            zzhvuVarZzc.zzb(bigInteger);
            zzhvuVarZzc.zzc(zzhmqVar.zze());
            return zzhvuVarZzc.zzd();
        } catch (zzids | IllegalArgumentException unused) {
            throw new GeneralSecurityException("Parsing RsaSsaPkcs1PublicKey failed");
        }
    }

    static /* synthetic */ zzhmq zzf(zzhvt zzhvtVar, zzhdi zzhdiVar) {
        zzhsu zzhsuVarZzk = zzhsv.zzk();
        zzhsuVarZzk.zza(0);
        zzhsuVarZzk.zzb(zzi(zzhvtVar.zze()));
        byte[] bArrZza = zzhjv.zza(zzhvtVar.zzi().zzb(zzhdiVar));
        zzibz zzibzVar = zzibz.zza;
        zzhsuVarZzk.zzc(zzibz.zzs(bArrZza, 0, bArrZza.length));
        byte[] bArrZza2 = zzhjv.zza(zzhvtVar.zzf().zzb(zzhdiVar));
        zzhsuVarZzk.zzd(zzibz.zzs(bArrZza2, 0, bArrZza2.length));
        byte[] bArrZza3 = zzhjv.zza(zzhvtVar.zzh().zzb(zzhdiVar));
        zzhsuVarZzk.zze(zzibz.zzs(bArrZza3, 0, bArrZza3.length));
        byte[] bArrZza4 = zzhjv.zza(zzhvtVar.zzj().zzb(zzhdiVar));
        zzhsuVarZzk.zzf(zzibz.zzs(bArrZza4, 0, bArrZza4.length));
        byte[] bArrZza5 = zzhjv.zza(zzhvtVar.zzk().zzb(zzhdiVar));
        zzhsuVarZzk.zzg(zzibz.zzs(bArrZza5, 0, bArrZza5.length));
        byte[] bArrZza6 = zzhjv.zza(zzhvtVar.zzl().zzb(zzhdiVar));
        zzhsuVarZzk.zzh(zzibz.zzs(bArrZza6, 0, bArrZza6.length));
        return zzhmq.zza("type.googleapis.com/google.crypto.tink.RsaSsaPkcs1PrivateKey", ((zzhsv) zzhsuVarZzk.zzbu()).zzaM(), zzhrq.ASYMMETRIC_PRIVATE, (zzhsn) zzj.zzb(zzhvtVar.zzd().zze()), zzhvtVar.zze().zzb());
    }

    static /* synthetic */ zzhvt zzg(zzhmq zzhmqVar, zzhdi zzhdiVar) throws GeneralSecurityException {
        if (!zzhmqVar.zzg().equals("type.googleapis.com/google.crypto.tink.RsaSsaPkcs1PrivateKey")) {
            String strZzg = zzhmqVar.zzg();
            String.valueOf(strZzg);
            throw new IllegalArgumentException("Wrong type URL in call to RsaSsaPkcs1ProtoSerialization.parsePrivateKey: ".concat(String.valueOf(strZzg)));
        }
        try {
            zzhsv zzhsvVarZzj = zzhsv.zzj(zzhmqVar.zzb(), zzicn.zza());
            if (zzhsvVarZzj.zza() != 0) {
                throw new GeneralSecurityException("Only version 0 keys are accepted");
            }
            zzhsx zzhsxVarZzb = zzhsvVarZzj.zzb();
            if (zzhsxVarZzb.zza() != 0) {
                throw new GeneralSecurityException("Only version 0 keys are accepted");
            }
            BigInteger bigInteger = new BigInteger(1, zzhsxVarZzb.zzc().zzz());
            int iBitLength = bigInteger.bitLength();
            BigInteger bigInteger2 = new BigInteger(1, zzhsxVarZzb.zzd().zzz());
            zzhvo zzhvoVarZzb = zzhvr.zzb();
            zzhvoVarZzb.zzd((zzhvp) zzk.zzc(zzhsxVarZzb.zzb().zza()));
            zzhvoVarZzb.zzb(bigInteger2);
            zzhvoVarZzb.zza(iBitLength);
            zzhvoVarZzb.zzc((zzhvq) zzj.zzc(zzhmqVar.zzd()));
            zzhvr zzhvrVarZze = zzhvoVarZzb.zze();
            zzhvu zzhvuVarZzc = zzhvv.zzc();
            zzhvuVarZzc.zza(zzhvrVarZze);
            zzhvuVarZzc.zzb(bigInteger);
            zzhvuVarZzc.zzc(zzhmqVar.zze());
            zzhvv zzhvvVarZzd = zzhvuVarZzc.zzd();
            zzhvs zzhvsVarZzc = zzhvt.zzc();
            zzhvsVarZzc.zza(zzhvvVarZzd);
            zzhvsVarZzc.zzb(zzj(zzhsvVarZzj.zzd(), zzhdiVar), zzj(zzhsvVarZzj.zze(), zzhdiVar));
            zzhvsVarZzc.zzc(zzj(zzhsvVarZzj.zzc(), zzhdiVar));
            zzhvsVarZzc.zzd(zzj(zzhsvVarZzj.zzg(), zzhdiVar), zzj(zzhsvVarZzj.zzh(), zzhdiVar));
            zzhvsVarZzc.zze(zzj(zzhsvVarZzj.zzi(), zzhdiVar));
            return zzhvsVarZzc.zzf();
        } catch (zzids | IllegalArgumentException unused) {
            throw new GeneralSecurityException("Parsing RsaSsaPkcs1PrivateKey failed");
        }
    }

    private static zzhst zzh(zzhvr zzhvrVar) throws GeneralSecurityException {
        zzhss zzhssVarZzb = zzhst.zzb();
        zzhssVarZzb.zza((zzhri) zzk.zzb(zzhvrVar.zzf()));
        return (zzhst) zzhssVarZzb.zzbu();
    }

    private static zzhsx zzi(zzhvv zzhvvVar) throws GeneralSecurityException {
        zzhsw zzhswVarZzg = zzhsx.zzg();
        zzhswVarZzg.zza(zzh(zzhvvVar.zzf()));
        byte[] bArrZza = zzhjv.zza(zzhvvVar.zzd());
        zzibz zzibzVar = zzibz.zza;
        zzhswVarZzg.zzb(zzibz.zzs(bArrZza, 0, bArrZza.length));
        byte[] bArrZza2 = zzhjv.zza(zzhvvVar.zzf().zzd());
        zzhswVarZzg.zzc(zzibz.zzs(bArrZza2, 0, bArrZza2.length));
        return (zzhsx) zzhswVarZzg.zzbu();
    }

    private static zzhzz zzj(zzibz zzibzVar, zzhdi zzhdiVar) {
        return zzhzz.zza(new BigInteger(1, zzibzVar.zzz()), zzhdiVar);
    }
}
