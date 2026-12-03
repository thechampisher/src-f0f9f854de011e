package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhid {
    public static final /* synthetic */ int zza = 0;
    private static final zzhzy zzb;
    private static final zzhmc zzc;
    private static final zzhlz zzd;
    private static final zzhkx zze;
    private static final zzhku zzf;

    static {
        zzhzy zzhzyVarZza = zzhnc.zza("type.googleapis.com/google.crypto.tink.AesGcmKey");
        zzb = zzhzyVarZza;
        zzc = zzhmc.zzd(zzhic.zza, zzhfb.class, zzhmr.class);
        zzd = zzhlz.zzd(zzhhz.zza, zzhzyVarZza, zzhmr.class);
        zze = zzhkx.zzd(zzhia.zza, zzheu.class, zzhmq.class);
        zzf = zzhku.zzd(zzhib.zza, zzhzyVarZza, zzhmq.class);
    }

    public static void zza(zzhlv zzhlvVar) throws GeneralSecurityException {
        zzhlvVar.zzd(zzc);
        zzhlvVar.zze(zzd);
        zzhlvVar.zzb(zze);
        zzhlvVar.zzc(zzf);
    }

    static /* synthetic */ zzhmr zzb(zzhfb zzhfbVar) {
        zzhrt zzhrtVarZze = zzhru.zze();
        zzhrtVarZze.zza("type.googleapis.com/google.crypto.tink.AesGcmKey");
        zzhqi zzhqiVarZzd = zzhqj.zzd();
        zzhqiVarZzd.zza(zzhfbVar.zzc());
        zzhrtVarZze.zzb(((zzhqj) zzhqiVarZzd.zzbu()).zzaM());
        zzhrtVarZze.zzc(zzf(zzhfbVar.zzd()));
        return zzhmr.zza((zzhru) zzhrtVarZze.zzbu());
    }

    static /* synthetic */ zzhfb zzc(zzhmr zzhmrVar) throws GeneralSecurityException {
        if (!zzhmrVar.zzc().zza().equals("type.googleapis.com/google.crypto.tink.AesGcmKey")) {
            String strZza = zzhmrVar.zzc().zza();
            String.valueOf(strZza);
            throw new IllegalArgumentException("Wrong type URL in call to AesGcmProtoSerialization.parseParameters: ".concat(String.valueOf(strZza)));
        }
        try {
            zzhqj zzhqjVarZzc = zzhqj.zzc(zzhmrVar.zzc().zzb(), zzicn.zza());
            if (zzhqjVarZzc.zzb() != 0) {
                throw new GeneralSecurityException("Only version 0 parameters are accepted");
            }
            zzhez zzhezVarZzb = zzhfb.zzb();
            zzhezVarZzb.zza(zzhqjVarZzc.zza());
            zzhezVarZzb.zzb(12);
            zzhezVarZzb.zzc(16);
            zzhezVarZzb.zzd(zzg(zzhmrVar.zzc().zzc()));
            return zzhezVarZzb.zze();
        } catch (zzids e) {
            throw new GeneralSecurityException("Parsing AesGcmParameters failed: ", e);
        }
    }

    static /* synthetic */ zzhmq zzd(zzheu zzheuVar, zzhdi zzhdiVar) {
        zzhqg zzhqgVarZzd = zzhqh.zzd();
        byte[] bArrZzc = zzheuVar.zze().zzc(zzhdiVar);
        zzhqgVarZzd.zza(zzibz.zzs(bArrZzc, 0, bArrZzc.length));
        return zzhmq.zza("type.googleapis.com/google.crypto.tink.AesGcmKey", ((zzhqh) zzhqgVarZzd.zzbu()).zzaM(), zzhrq.SYMMETRIC, zzf(zzheuVar.zzf().zzd()), zzheuVar.zzb());
    }

    static /* synthetic */ zzheu zze(zzhmq zzhmqVar, zzhdi zzhdiVar) throws GeneralSecurityException {
        if (!zzhmqVar.zzg().equals("type.googleapis.com/google.crypto.tink.AesGcmKey")) {
            throw new IllegalArgumentException("Wrong type URL in call to AesGcmProtoSerialization.parseKey");
        }
        try {
            zzhqh zzhqhVarZzc = zzhqh.zzc(zzhmqVar.zzb(), zzicn.zza());
            if (zzhqhVarZzc.zza() != 0) {
                throw new GeneralSecurityException("Only version 0 keys are accepted");
            }
            zzhez zzhezVarZzb = zzhfb.zzb();
            zzhezVarZzb.zza(zzhqhVarZzc.zzb().zzb());
            zzhezVarZzb.zzb(12);
            zzhezVarZzb.zzc(16);
            zzhezVarZzb.zzd(zzg(zzhmqVar.zzd()));
            zzhfb zzhfbVarZze = zzhezVarZzb.zze();
            zzhet zzhetVarZzd = zzheu.zzd();
            zzhetVarZzd.zza(zzhfbVarZze);
            zzhetVarZzd.zzb(zziaa.zza(zzhqhVarZzc.zzb().zzz(), zzhdiVar));
            zzhetVarZzd.zzc(zzhmqVar.zze());
            return zzhetVarZzd.zzd();
        } catch (zzids unused) {
            throw new GeneralSecurityException("Parsing AesGcmKey failed");
        }
    }

    private static zzhsn zzf(zzhfa zzhfaVar) throws GeneralSecurityException {
        if (zzhfa.zza.equals(zzhfaVar)) {
            return zzhsn.TINK;
        }
        if (zzhfa.zzb.equals(zzhfaVar)) {
            return zzhsn.CRUNCHY;
        }
        if (zzhfa.zzc.equals(zzhfaVar)) {
            return zzhsn.RAW;
        }
        String strValueOf = String.valueOf(zzhfaVar);
        String.valueOf(strValueOf);
        throw new GeneralSecurityException("Unable to serialize variant: ".concat(String.valueOf(strValueOf)));
    }

    private static zzhfa zzg(zzhsn zzhsnVar) throws GeneralSecurityException {
        int iOrdinal = zzhsnVar.ordinal();
        if (iOrdinal == 1) {
            return zzhfa.zza;
        }
        if (iOrdinal != 2) {
            if (iOrdinal == 3) {
                return zzhfa.zzc;
            }
            if (iOrdinal != 4) {
                int iZza = zzhsnVar.zza();
                StringBuilder sb = new StringBuilder(String.valueOf(iZza).length() + 34);
                sb.append("Unable to parse OutputPrefixType: ");
                sb.append(iZza);
                throw new GeneralSecurityException(sb.toString());
            }
        }
        return zzhfa.zzb;
    }
}
