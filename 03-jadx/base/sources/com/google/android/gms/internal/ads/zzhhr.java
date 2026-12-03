package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhhr {
    public static final /* synthetic */ int zza = 0;
    private static final zzhzy zzb;
    private static final zzhmc zzc;
    private static final zzhlz zzd;
    private static final zzhkx zze;
    private static final zzhku zzf;

    static {
        zzhzy zzhzyVarZza = zzhnc.zza("type.googleapis.com/google.crypto.tink.AesCtrHmacAeadKey");
        zzb = zzhzyVarZza;
        zzc = zzhmc.zzd(zzhhq.zza, zzhek.class, zzhmr.class);
        zzd = zzhlz.zzd(zzhhn.zza, zzhzyVarZza, zzhmr.class);
        zze = zzhkx.zzd(zzhho.zza, zzhec.class, zzhmq.class);
        zzf = zzhku.zzd(zzhhp.zza, zzhzyVarZza, zzhmq.class);
    }

    public static void zza(zzhlv zzhlvVar) throws GeneralSecurityException {
        zzhlvVar.zzd(zzc);
        zzhlvVar.zze(zzd);
        zzhlvVar.zzb(zze);
        zzhlvVar.zzc(zzf);
    }

    static /* synthetic */ zzhmr zzb(zzhek zzhekVar) {
        zzhrt zzhrtVarZze = zzhru.zze();
        zzhrtVarZze.zza("type.googleapis.com/google.crypto.tink.AesCtrHmacAeadKey");
        zzhps zzhpsVarZzd = zzhpt.zzd();
        zzhpw zzhpwVarZzc = zzhpx.zzc();
        zzhpy zzhpyVarZzb = zzhpz.zzb();
        zzhpyVarZzb.zza(zzhekVar.zzf());
        zzhpwVarZzc.zza((zzhpz) zzhpyVarZzb.zzbu());
        zzhpwVarZzc.zzb(zzhekVar.zzc());
        zzhpsVarZzd.zza((zzhpx) zzhpwVarZzc.zzbu());
        zzhrl zzhrlVarZze = zzhrm.zze();
        zzhrlVarZze.zza(zzi(zzhekVar));
        zzhrlVarZze.zzb(zzhekVar.zzd());
        zzhpsVarZzd.zzb((zzhrm) zzhrlVarZze.zzbu());
        zzhrtVarZze.zzb(((zzhpt) zzhpsVarZzd.zzbu()).zzaM());
        zzhrtVarZze.zzc(zzf(zzhekVar.zzg()));
        return zzhmr.zza((zzhru) zzhrtVarZze.zzbu());
    }

    static /* synthetic */ zzhek zzc(zzhmr zzhmrVar) throws GeneralSecurityException {
        if (!zzhmrVar.zzc().zza().equals("type.googleapis.com/google.crypto.tink.AesCtrHmacAeadKey")) {
            String strZza = zzhmrVar.zzc().zza();
            String.valueOf(strZza);
            throw new IllegalArgumentException("Wrong type URL in call to AesCtrHmacAeadProtoSerialization.parseParameters: ".concat(String.valueOf(strZza)));
        }
        try {
            zzhpt zzhptVarZzc = zzhpt.zzc(zzhmrVar.zzc().zzb(), zzicn.zza());
            if (zzhptVarZzc.zzb().zzc() != 0) {
                throw new GeneralSecurityException("Only version 0 keys are accepted");
            }
            zzheh zzhehVarZzb = zzhek.zzb();
            zzhehVarZzb.zza(zzhptVarZzc.zza().zzb());
            zzhehVarZzb.zzb(zzhptVarZzc.zzb().zzb());
            zzhehVarZzb.zzc(zzhptVarZzc.zza().zza().zza());
            zzhehVarZzb.zzd(zzhptVarZzc.zzb().zza().zzb());
            zzhehVarZzb.zzf(zzh(zzhptVarZzc.zzb().zza().zza()));
            zzhehVarZzb.zze(zzg(zzhmrVar.zzc().zzc()));
            return zzhehVarZzb.zzg();
        } catch (zzids e) {
            throw new GeneralSecurityException("Parsing AesCtrHmacAeadParameters failed: ", e);
        }
    }

    static /* synthetic */ zzhmq zzd(zzhec zzhecVar, zzhdi zzhdiVar) {
        zzhpq zzhpqVarZze = zzhpr.zze();
        zzhpu zzhpuVarZzd = zzhpv.zzd();
        zzhpy zzhpyVarZzb = zzhpz.zzb();
        zzhpyVarZzb.zza(zzhecVar.zzg().zzf());
        zzhpuVarZzd.zza((zzhpz) zzhpyVarZzb.zzbu());
        byte[] bArrZzc = zzhecVar.zze().zzc(zzhdiVar);
        zzhpuVarZzd.zzb(zzibz.zzs(bArrZzc, 0, bArrZzc.length));
        zzhpqVarZze.zza((zzhpv) zzhpuVarZzd.zzbu());
        zzhrj zzhrjVarZze = zzhrk.zze();
        zzhrjVarZze.zza(zzi(zzhecVar.zzg()));
        byte[] bArrZzc2 = zzhecVar.zzf().zzc(zzhdiVar);
        zzhrjVarZze.zzb(zzibz.zzs(bArrZzc2, 0, bArrZzc2.length));
        zzhpqVarZze.zzb((zzhrk) zzhrjVarZze.zzbu());
        return zzhmq.zza("type.googleapis.com/google.crypto.tink.AesCtrHmacAeadKey", ((zzhpr) zzhpqVarZze.zzbu()).zzaM(), zzhrq.SYMMETRIC, zzf(zzhecVar.zzg().zzg()), zzhecVar.zzb());
    }

    static /* synthetic */ zzhec zze(zzhmq zzhmqVar, zzhdi zzhdiVar) throws GeneralSecurityException {
        if (!zzhmqVar.zzg().equals("type.googleapis.com/google.crypto.tink.AesCtrHmacAeadKey")) {
            throw new IllegalArgumentException("Wrong type URL in call to AesCtrHmacAeadProtoSerialization.parseKey");
        }
        try {
            zzhpr zzhprVarZzd = zzhpr.zzd(zzhmqVar.zzb(), zzicn.zza());
            if (zzhprVarZzd.zza() != 0) {
                throw new GeneralSecurityException("Only version 0 keys are accepted");
            }
            if (zzhprVarZzd.zzb().zza() != 0) {
                throw new GeneralSecurityException("Only version 0 keys inner AES CTR keys are accepted");
            }
            if (zzhprVarZzd.zzc().zza() != 0) {
                throw new GeneralSecurityException("Only version 0 keys inner HMAC keys are accepted");
            }
            zzheh zzhehVarZzb = zzhek.zzb();
            zzhehVarZzb.zza(zzhprVarZzd.zzb().zzc().zzb());
            zzhehVarZzb.zzb(zzhprVarZzd.zzc().zzc().zzb());
            zzhehVarZzb.zzc(zzhprVarZzd.zzb().zzb().zza());
            zzhehVarZzb.zzd(zzhprVarZzd.zzc().zzb().zzb());
            zzhehVarZzb.zzf(zzh(zzhprVarZzd.zzc().zzb().zza()));
            zzhehVarZzb.zze(zzg(zzhmqVar.zzd()));
            zzhek zzhekVarZzg = zzhehVarZzb.zzg();
            zzheb zzhebVarZzd = zzhec.zzd();
            zzhebVarZzd.zza(zzhekVarZzg);
            zzhebVarZzd.zzb(zziaa.zza(zzhprVarZzd.zzb().zzc().zzz(), zzhdiVar));
            zzhebVarZzd.zzc(zziaa.zza(zzhprVarZzd.zzc().zzc().zzz(), zzhdiVar));
            zzhebVarZzd.zzd(zzhmqVar.zze());
            return zzhebVarZzd.zze();
        } catch (zzids unused) {
            throw new GeneralSecurityException("Parsing AesCtrHmacAeadKey failed");
        }
    }

    private static zzhsn zzf(zzhej zzhejVar) throws GeneralSecurityException {
        if (zzhej.zza.equals(zzhejVar)) {
            return zzhsn.TINK;
        }
        if (zzhej.zzb.equals(zzhejVar)) {
            return zzhsn.CRUNCHY;
        }
        if (zzhej.zzc.equals(zzhejVar)) {
            return zzhsn.RAW;
        }
        String strValueOf = String.valueOf(zzhejVar);
        String.valueOf(strValueOf);
        throw new GeneralSecurityException("Unable to serialize variant: ".concat(String.valueOf(strValueOf)));
    }

    private static zzhej zzg(zzhsn zzhsnVar) throws GeneralSecurityException {
        int iOrdinal = zzhsnVar.ordinal();
        if (iOrdinal == 1) {
            return zzhej.zza;
        }
        if (iOrdinal != 2) {
            if (iOrdinal == 3) {
                return zzhej.zzc;
            }
            if (iOrdinal != 4) {
                int iZza = zzhsnVar.zza();
                StringBuilder sb = new StringBuilder(String.valueOf(iZza).length() + 34);
                sb.append("Unable to parse OutputPrefixType: ");
                sb.append(iZza);
                throw new GeneralSecurityException(sb.toString());
            }
        }
        return zzhej.zzb;
    }

    private static zzhei zzh(zzhri zzhriVar) throws GeneralSecurityException {
        int iOrdinal = zzhriVar.ordinal();
        if (iOrdinal == 1) {
            return zzhei.zza;
        }
        if (iOrdinal == 2) {
            return zzhei.zzd;
        }
        if (iOrdinal == 3) {
            return zzhei.zzc;
        }
        if (iOrdinal == 4) {
            return zzhei.zze;
        }
        if (iOrdinal == 5) {
            return zzhei.zzb;
        }
        int iZza = zzhriVar.zza();
        StringBuilder sb = new StringBuilder(String.valueOf(iZza).length() + 26);
        sb.append("Unable to parse HashType: ");
        sb.append(iZza);
        throw new GeneralSecurityException(sb.toString());
    }

    private static zzhro zzi(zzhek zzhekVar) throws GeneralSecurityException {
        zzhri zzhriVar;
        zzhrn zzhrnVarZzc = zzhro.zzc();
        zzhrnVarZzc.zzb(zzhekVar.zze());
        zzhei zzheiVarZzh = zzhekVar.zzh();
        if (zzhei.zza.equals(zzheiVarZzh)) {
            zzhriVar = zzhri.SHA1;
        } else if (zzhei.zzb.equals(zzheiVarZzh)) {
            zzhriVar = zzhri.SHA224;
        } else if (zzhei.zzc.equals(zzheiVarZzh)) {
            zzhriVar = zzhri.SHA256;
        } else if (zzhei.zzd.equals(zzheiVarZzh)) {
            zzhriVar = zzhri.SHA384;
        } else {
            if (!zzhei.zze.equals(zzheiVarZzh)) {
                String strValueOf = String.valueOf(zzheiVarZzh);
                String.valueOf(strValueOf);
                throw new GeneralSecurityException("Unable to serialize HashType ".concat(String.valueOf(strValueOf)));
            }
            zzhriVar = zzhri.SHA512;
        }
        zzhrnVarZzc.zza(zzhriVar);
        return (zzhro) zzhrnVarZzc.zzbu();
    }
}
