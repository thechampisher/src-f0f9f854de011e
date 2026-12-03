package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhhw {
    public static final /* synthetic */ int zza = 0;
    private static final zzhzy zzb;
    private static final zzhmc zzc;
    private static final zzhlz zzd;
    private static final zzhkx zze;
    private static final zzhku zzf;

    static {
        zzhzy zzhzyVarZza = zzhnc.zza("type.googleapis.com/google.crypto.tink.AesEaxKey");
        zzb = zzhzyVarZza;
        zzc = zzhmc.zzd(zzhhv.zza, zzhes.class, zzhmr.class);
        zzd = zzhlz.zzd(zzhhs.zza, zzhzyVarZza, zzhmr.class);
        zze = zzhkx.zzd(zzhht.zza, zzhem.class, zzhmq.class);
        zzf = zzhku.zzd(zzhhu.zza, zzhzyVarZza, zzhmq.class);
    }

    public static void zza(zzhlv zzhlvVar) throws GeneralSecurityException {
        zzhlvVar.zzd(zzc);
        zzhlvVar.zze(zzd);
        zzhlvVar.zzb(zze);
        zzhlvVar.zzc(zzf);
    }

    static /* synthetic */ zzhmr zzb(zzhes zzhesVar) {
        zzhrt zzhrtVarZze = zzhru.zze();
        zzhrtVarZze.zza("type.googleapis.com/google.crypto.tink.AesEaxKey");
        zzhqc zzhqcVarZzd = zzhqd.zzd();
        zzhqcVarZzd.zza(zzh(zzhesVar));
        zzhqcVarZzd.zzb(zzhesVar.zzc());
        zzhrtVarZze.zzb(((zzhqd) zzhqcVarZzd.zzbu()).zzaM());
        zzhrtVarZze.zzc(zzf(zzhesVar.zze()));
        return zzhmr.zza((zzhru) zzhrtVarZze.zzbu());
    }

    static /* synthetic */ zzhes zzc(zzhmr zzhmrVar) throws GeneralSecurityException {
        if (!zzhmrVar.zzc().zza().equals("type.googleapis.com/google.crypto.tink.AesEaxKey")) {
            String strZza = zzhmrVar.zzc().zza();
            String.valueOf(strZza);
            throw new IllegalArgumentException("Wrong type URL in call to AesEaxProtoSerialization.parseParameters: ".concat(String.valueOf(strZza)));
        }
        try {
            zzhqd zzhqdVarZzc = zzhqd.zzc(zzhmrVar.zzc().zzb(), zzicn.zza());
            zzheq zzheqVarZzb = zzhes.zzb();
            zzheqVarZzb.zza(zzhqdVarZzc.zzb());
            zzheqVarZzb.zzb(zzhqdVarZzc.zza().zza());
            zzheqVarZzb.zzc(16);
            zzheqVarZzb.zzd(zzg(zzhmrVar.zzc().zzc()));
            return zzheqVarZzb.zze();
        } catch (zzids e) {
            throw new GeneralSecurityException("Parsing AesEaxParameters failed: ", e);
        }
    }

    static /* synthetic */ zzhmq zzd(zzhem zzhemVar, zzhdi zzhdiVar) {
        zzhqa zzhqaVarZze = zzhqb.zze();
        zzhqaVarZze.zza(zzh(zzhemVar.zzf()));
        byte[] bArrZzc = zzhemVar.zze().zzc(zzhdiVar);
        zzhqaVarZze.zzb(zzibz.zzs(bArrZzc, 0, bArrZzc.length));
        return zzhmq.zza("type.googleapis.com/google.crypto.tink.AesEaxKey", ((zzhqb) zzhqaVarZze.zzbu()).zzaM(), zzhrq.SYMMETRIC, zzf(zzhemVar.zzf().zze()), zzhemVar.zzb());
    }

    static /* synthetic */ zzhem zze(zzhmq zzhmqVar, zzhdi zzhdiVar) throws GeneralSecurityException {
        if (!zzhmqVar.zzg().equals("type.googleapis.com/google.crypto.tink.AesEaxKey")) {
            throw new IllegalArgumentException("Wrong type URL in call to AesEaxProtoSerialization.parseKey");
        }
        try {
            zzhqb zzhqbVarZzd = zzhqb.zzd(zzhmqVar.zzb(), zzicn.zza());
            if (zzhqbVarZzd.zza() != 0) {
                throw new GeneralSecurityException("Only version 0 keys are accepted");
            }
            zzheq zzheqVarZzb = zzhes.zzb();
            zzheqVarZzb.zza(zzhqbVarZzd.zzc().zzb());
            zzheqVarZzb.zzb(zzhqbVarZzd.zzb().zza());
            zzheqVarZzb.zzc(16);
            zzheqVarZzb.zzd(zzg(zzhmqVar.zzd()));
            zzhes zzhesVarZze = zzheqVarZzb.zze();
            zzhel zzhelVarZzd = zzhem.zzd();
            zzhelVarZzd.zza(zzhesVarZze);
            zzhelVarZzd.zzb(zziaa.zza(zzhqbVarZzd.zzc().zzz(), zzhdiVar));
            zzhelVarZzd.zzc(zzhmqVar.zze());
            return zzhelVarZzd.zzd();
        } catch (zzids unused) {
            throw new GeneralSecurityException("Parsing AesEaxKey failed");
        }
    }

    private static zzhsn zzf(zzher zzherVar) throws GeneralSecurityException {
        if (zzher.zza.equals(zzherVar)) {
            return zzhsn.TINK;
        }
        if (zzher.zzb.equals(zzherVar)) {
            return zzhsn.CRUNCHY;
        }
        if (zzher.zzc.equals(zzherVar)) {
            return zzhsn.RAW;
        }
        String strValueOf = String.valueOf(zzherVar);
        String.valueOf(strValueOf);
        throw new GeneralSecurityException("Unable to serialize variant: ".concat(String.valueOf(strValueOf)));
    }

    private static zzher zzg(zzhsn zzhsnVar) throws GeneralSecurityException {
        int iOrdinal = zzhsnVar.ordinal();
        if (iOrdinal == 1) {
            return zzher.zza;
        }
        if (iOrdinal != 2) {
            if (iOrdinal == 3) {
                return zzher.zzc;
            }
            if (iOrdinal != 4) {
                int iZza = zzhsnVar.zza();
                StringBuilder sb = new StringBuilder(String.valueOf(iZza).length() + 34);
                sb.append("Unable to parse OutputPrefixType: ");
                sb.append(iZza);
                throw new GeneralSecurityException(sb.toString());
            }
        }
        return zzher.zzb;
    }

    private static zzhqf zzh(zzhes zzhesVar) throws GeneralSecurityException {
        zzhqe zzhqeVarZzb = zzhqf.zzb();
        zzhqeVarZzb.zza(zzhesVar.zzd());
        return (zzhqf) zzhqeVarZzb.zzbu();
    }
}
