package com.google.android.gms.internal.ads;

import java.math.BigInteger;
import java.security.GeneralSecurityException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhxz {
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
        zzhzy zzhzyVarZza = zzhnc.zza("type.googleapis.com/google.crypto.tink.RsaSsaPssPrivateKey");
        zzb = zzhzyVarZza;
        zzhzy zzhzyVarZza2 = zzhnc.zza("type.googleapis.com/google.crypto.tink.RsaSsaPssPublicKey");
        zzc = zzhzyVarZza2;
        zzd = zzhmc.zzd(zzhxy.zza, zzhwd.class, zzhmr.class);
        zze = zzhlz.zzd(zzhxt.zza, zzhzyVarZza, zzhmr.class);
        zzf = zzhkx.zzd(zzhxu.zza, zzhwh.class, zzhmq.class);
        zzg = zzhku.zzd(zzhxv.zza, zzhzyVarZza2, zzhmq.class);
        zzh = zzhkx.zzd(zzhxw.zza, zzhwf.class, zzhmq.class);
        zzi = zzhku.zzd(zzhxx.zza, zzhzyVarZza, zzhmq.class);
        zzhki zzhkiVarZza = zzhkj.zza();
        zzhkiVarZza.zza(zzhsn.RAW, zzhwc.zzd);
        zzhkiVarZza.zza(zzhsn.TINK, zzhwc.zza);
        zzhkiVarZza.zza(zzhsn.CRUNCHY, zzhwc.zzb);
        zzhkiVarZza.zza(zzhsn.LEGACY, zzhwc.zzc);
        zzj = zzhkiVarZza.zzb();
        zzhki zzhkiVarZza2 = zzhkj.zza();
        zzhkiVarZza2.zza(zzhri.SHA256, zzhwb.zza);
        zzhkiVarZza2.zza(zzhri.SHA384, zzhwb.zzb);
        zzhkiVarZza2.zza(zzhri.SHA512, zzhwb.zzc);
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

    static /* synthetic */ zzhmr zzb(zzhwd zzhwdVar) {
        zzhrt zzhrtVarZze = zzhru.zze();
        zzhrtVarZze.zza("type.googleapis.com/google.crypto.tink.RsaSsaPssPrivateKey");
        zzhsy zzhsyVarZze = zzhsz.zze();
        zzhsyVarZze.zza(zzh(zzhwdVar));
        zzhsyVarZze.zzb(zzhwdVar.zzc());
        byte[] bArrZza = zzhjv.zza(zzhwdVar.zzd());
        zzibz zzibzVar = zzibz.zza;
        zzhsyVarZze.zzc(zzibz.zzs(bArrZza, 0, bArrZza.length));
        zzhrtVarZze.zzb(((zzhsz) zzhsyVarZze.zzbu()).zzaM());
        zzhrtVarZze.zzc((zzhsn) zzj.zzb(zzhwdVar.zze()));
        return zzhmr.zza((zzhru) zzhrtVarZze.zzbu());
    }

    static /* synthetic */ zzhwd zzc(zzhmr zzhmrVar) throws GeneralSecurityException {
        if (!zzhmrVar.zzc().zza().equals("type.googleapis.com/google.crypto.tink.RsaSsaPssPrivateKey")) {
            String strZza = zzhmrVar.zzc().zza();
            String.valueOf(strZza);
            throw new IllegalArgumentException("Wrong type URL in call to RsaSsaPssProtoSerialization.parseParameters: ".concat(String.valueOf(strZza)));
        }
        try {
            zzhsz zzhszVarZzd = zzhsz.zzd(zzhmrVar.zzc().zzb(), zzicn.zza());
            zzhwa zzhwaVarZzb = zzhwd.zzb();
            zzhkj zzhkjVar = zzk;
            zzhwaVarZzb.zzd((zzhwb) zzhkjVar.zzc(zzhszVarZzd.zza().zza()));
            zzhwaVarZzb.zze((zzhwb) zzhkjVar.zzc(zzhszVarZzd.zza().zzb()));
            zzhwaVarZzb.zzb(new BigInteger(1, zzhszVarZzd.zzc().zzz()));
            zzhwaVarZzb.zza(zzhszVarZzd.zzb());
            zzhwaVarZzb.zzf(zzhszVarZzd.zza().zzc());
            zzhwaVarZzb.zzc((zzhwc) zzj.zzc(zzhmrVar.zzc().zzc()));
            return zzhwaVarZzb.zzg();
        } catch (zzids e) {
            throw new GeneralSecurityException("Parsing RsaSsaPssParameters failed: ", e);
        }
    }

    static /* synthetic */ zzhwh zze(zzhmq zzhmqVar, zzhdi zzhdiVar) throws GeneralSecurityException {
        if (!zzhmqVar.zzg().equals("type.googleapis.com/google.crypto.tink.RsaSsaPssPublicKey")) {
            String strZzg = zzhmqVar.zzg();
            String.valueOf(strZzg);
            throw new IllegalArgumentException("Wrong type URL in call to RsaSsaPssProtoSerialization.parsePublicKey: ".concat(String.valueOf(strZzg)));
        }
        try {
            zzhtf zzhtfVarZze = zzhtf.zze(zzhmqVar.zzb(), zzicn.zza());
            if (zzhtfVarZze.zza() != 0) {
                throw new GeneralSecurityException("Only version 0 keys are accepted");
            }
            BigInteger bigInteger = new BigInteger(1, zzhtfVarZze.zzc().zzz());
            int iBitLength = bigInteger.bitLength();
            zzhwa zzhwaVarZzb = zzhwd.zzb();
            zzhkj zzhkjVar = zzk;
            zzhwaVarZzb.zzd((zzhwb) zzhkjVar.zzc(zzhtfVarZze.zzb().zza()));
            zzhwaVarZzb.zze((zzhwb) zzhkjVar.zzc(zzhtfVarZze.zzb().zzb()));
            zzhwaVarZzb.zzb(new BigInteger(1, zzhtfVarZze.zzd().zzz()));
            zzhwaVarZzb.zza(iBitLength);
            zzhwaVarZzb.zzf(zzhtfVarZze.zzb().zzc());
            zzhwaVarZzb.zzc((zzhwc) zzj.zzc(zzhmqVar.zzd()));
            zzhwd zzhwdVarZzg = zzhwaVarZzb.zzg();
            zzhwg zzhwgVarZzc = zzhwh.zzc();
            zzhwgVarZzc.zza(zzhwdVarZzg);
            zzhwgVarZzc.zzb(bigInteger);
            zzhwgVarZzc.zzc(zzhmqVar.zze());
            return zzhwgVarZzc.zzd();
        } catch (zzids | IllegalArgumentException unused) {
            throw new GeneralSecurityException("Parsing RsaSsaPssPublicKey failed");
        }
    }

    static /* synthetic */ zzhmq zzf(zzhwf zzhwfVar, zzhdi zzhdiVar) {
        zzhtc zzhtcVarZzk = zzhtd.zzk();
        zzhtcVarZzk.zza(0);
        zzhtcVarZzk.zzb(zzi(zzhwfVar.zze()));
        byte[] bArrZza = zzhjv.zza(zzhwfVar.zzi().zzb(zzhdiVar));
        zzibz zzibzVar = zzibz.zza;
        zzhtcVarZzk.zzc(zzibz.zzs(bArrZza, 0, bArrZza.length));
        byte[] bArrZza2 = zzhjv.zza(zzhwfVar.zzf().zzb(zzhdiVar));
        zzhtcVarZzk.zzd(zzibz.zzs(bArrZza2, 0, bArrZza2.length));
        byte[] bArrZza3 = zzhjv.zza(zzhwfVar.zzh().zzb(zzhdiVar));
        zzhtcVarZzk.zze(zzibz.zzs(bArrZza3, 0, bArrZza3.length));
        byte[] bArrZza4 = zzhjv.zza(zzhwfVar.zzj().zzb(zzhdiVar));
        zzhtcVarZzk.zzf(zzibz.zzs(bArrZza4, 0, bArrZza4.length));
        byte[] bArrZza5 = zzhjv.zza(zzhwfVar.zzk().zzb(zzhdiVar));
        zzhtcVarZzk.zzg(zzibz.zzs(bArrZza5, 0, bArrZza5.length));
        byte[] bArrZza6 = zzhjv.zza(zzhwfVar.zzl().zzb(zzhdiVar));
        zzhtcVarZzk.zzh(zzibz.zzs(bArrZza6, 0, bArrZza6.length));
        return zzhmq.zza("type.googleapis.com/google.crypto.tink.RsaSsaPssPrivateKey", ((zzhtd) zzhtcVarZzk.zzbu()).zzaM(), zzhrq.ASYMMETRIC_PRIVATE, (zzhsn) zzj.zzb(zzhwfVar.zzd().zze()), zzhwfVar.zze().zzb());
    }

    static /* synthetic */ zzhwf zzg(zzhmq zzhmqVar, zzhdi zzhdiVar) throws GeneralSecurityException {
        if (!zzhmqVar.zzg().equals("type.googleapis.com/google.crypto.tink.RsaSsaPssPrivateKey")) {
            String strZzg = zzhmqVar.zzg();
            String.valueOf(strZzg);
            throw new IllegalArgumentException("Wrong type URL in call to RsaSsaPssProtoSerialization.parsePrivateKey: ".concat(String.valueOf(strZzg)));
        }
        try {
            zzhtd zzhtdVarZzj = zzhtd.zzj(zzhmqVar.zzb(), zzicn.zza());
            if (zzhtdVarZzj.zza() != 0) {
                throw new GeneralSecurityException("Only version 0 keys are accepted");
            }
            zzhtf zzhtfVarZzb = zzhtdVarZzj.zzb();
            if (zzhtfVarZzb.zza() != 0) {
                throw new GeneralSecurityException("Only version 0 keys are accepted");
            }
            BigInteger bigInteger = new BigInteger(1, zzhtfVarZzb.zzc().zzz());
            int iBitLength = bigInteger.bitLength();
            BigInteger bigInteger2 = new BigInteger(1, zzhtfVarZzb.zzd().zzz());
            zzhwa zzhwaVarZzb = zzhwd.zzb();
            zzhkj zzhkjVar = zzk;
            zzhwaVarZzb.zzd((zzhwb) zzhkjVar.zzc(zzhtfVarZzb.zzb().zza()));
            zzhwaVarZzb.zze((zzhwb) zzhkjVar.zzc(zzhtfVarZzb.zzb().zzb()));
            zzhwaVarZzb.zzb(bigInteger2);
            zzhwaVarZzb.zza(iBitLength);
            zzhwaVarZzb.zzf(zzhtfVarZzb.zzb().zzc());
            zzhwaVarZzb.zzc((zzhwc) zzj.zzc(zzhmqVar.zzd()));
            zzhwd zzhwdVarZzg = zzhwaVarZzb.zzg();
            zzhwg zzhwgVarZzc = zzhwh.zzc();
            zzhwgVarZzc.zza(zzhwdVarZzg);
            zzhwgVarZzc.zzb(bigInteger);
            zzhwgVarZzc.zzc(zzhmqVar.zze());
            zzhwh zzhwhVarZzd = zzhwgVarZzc.zzd();
            zzhwe zzhweVarZzc = zzhwf.zzc();
            zzhweVarZzc.zza(zzhwhVarZzd);
            zzhweVarZzc.zzb(zzj(zzhtdVarZzj.zzd(), zzhdiVar), zzj(zzhtdVarZzj.zze(), zzhdiVar));
            zzhweVarZzc.zzc(zzj(zzhtdVarZzj.zzc(), zzhdiVar));
            zzhweVarZzc.zzd(zzj(zzhtdVarZzj.zzg(), zzhdiVar), zzj(zzhtdVarZzj.zzh(), zzhdiVar));
            zzhweVarZzc.zze(zzj(zzhtdVarZzj.zzi(), zzhdiVar));
            return zzhweVarZzc.zzf();
        } catch (zzids | IllegalArgumentException unused) {
            throw new GeneralSecurityException("Parsing RsaSsaPssPrivateKey failed");
        }
    }

    private static zzhtb zzh(zzhwd zzhwdVar) throws GeneralSecurityException {
        zzhta zzhtaVarZzd = zzhtb.zzd();
        zzhkj zzhkjVar = zzk;
        zzhtaVarZzd.zza((zzhri) zzhkjVar.zzb(zzhwdVar.zzf()));
        zzhtaVarZzd.zzb((zzhri) zzhkjVar.zzb(zzhwdVar.zzg()));
        zzhtaVarZzd.zzc(zzhwdVar.zzh());
        return (zzhtb) zzhtaVarZzd.zzbu();
    }

    private static zzhtf zzi(zzhwh zzhwhVar) throws GeneralSecurityException {
        zzhte zzhteVarZzg = zzhtf.zzg();
        zzhteVarZzg.zzb(zzh(zzhwhVar.zzf()));
        byte[] bArrZza = zzhjv.zza(zzhwhVar.zzd());
        zzibz zzibzVar = zzibz.zza;
        zzhteVarZzg.zzc(zzibz.zzs(bArrZza, 0, bArrZza.length));
        byte[] bArrZza2 = zzhjv.zza(zzhwhVar.zzf().zzd());
        zzhteVarZzg.zzd(zzibz.zzs(bArrZza2, 0, bArrZza2.length));
        zzhteVarZzg.zza(0);
        return (zzhtf) zzhteVarZzg.zzbu();
    }

    private static zzhzz zzj(zzibz zzibzVar, zzhdi zzhdiVar) {
        return zzhzz.zza(new BigInteger(1, zzibzVar.zzz()), zzhdiVar);
    }
}
