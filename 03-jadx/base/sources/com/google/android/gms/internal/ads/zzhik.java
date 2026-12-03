package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhik {
    public static final /* synthetic */ int zza = 0;
    private static final zzhzy zzb;
    private static final zzhmc zzc;
    private static final zzhlz zzd;
    private static final zzhkx zze;
    private static final zzhku zzf;

    static {
        zzhzy zzhzyVarZza = zzhnc.zza("type.googleapis.com/google.crypto.tink.AesGcmSivKey");
        zzb = zzhzyVarZza;
        zzc = zzhmc.zzd(zzhij.zza, zzhfk.class, zzhmr.class);
        zzd = zzhlz.zzd(zzhig.zza, zzhzyVarZza, zzhmr.class);
        zze = zzhkx.zzd(zzhih.zza, zzhfd.class, zzhmq.class);
        zzf = zzhku.zzd(zzhii.zza, zzhzyVarZza, zzhmq.class);
    }

    public static void zza(zzhlv zzhlvVar) throws GeneralSecurityException {
        zzhlvVar.zzd(zzc);
        zzhlvVar.zze(zzd);
        zzhlvVar.zzb(zze);
        zzhlvVar.zzc(zzf);
    }

    static /* synthetic */ zzhmr zzb(zzhfk zzhfkVar) {
        zzhrt zzhrtVarZze = zzhru.zze();
        zzhrtVarZze.zza("type.googleapis.com/google.crypto.tink.AesGcmSivKey");
        zzhqm zzhqmVarZzd = zzhqn.zzd();
        zzhqmVarZzd.zza(zzhfkVar.zzc());
        zzhrtVarZze.zzb(((zzhqn) zzhqmVarZzd.zzbu()).zzaM());
        zzhrtVarZze.zzc(zzf(zzhfkVar.zzd()));
        return zzhmr.zza((zzhru) zzhrtVarZze.zzbu());
    }

    static /* synthetic */ zzhfk zzc(zzhmr zzhmrVar) throws GeneralSecurityException {
        if (!zzhmrVar.zzc().zza().equals("type.googleapis.com/google.crypto.tink.AesGcmSivKey")) {
            String strZza = zzhmrVar.zzc().zza();
            String.valueOf(strZza);
            throw new IllegalArgumentException("Wrong type URL in call to AesGcmSivProtoSerialization.parseParameters: ".concat(String.valueOf(strZza)));
        }
        try {
            zzhqn zzhqnVarZzc = zzhqn.zzc(zzhmrVar.zzc().zzb(), zzicn.zza());
            if (zzhqnVarZzc.zzb() != 0) {
                throw new GeneralSecurityException("Only version 0 parameters are accepted");
            }
            zzhfi zzhfiVarZzb = zzhfk.zzb();
            zzhfiVarZzb.zza(zzhqnVarZzc.zza());
            zzhfiVarZzb.zzb(zzg(zzhmrVar.zzc().zzc()));
            return zzhfiVarZzb.zzc();
        } catch (zzids e) {
            throw new GeneralSecurityException("Parsing AesGcmSivParameters failed: ", e);
        }
    }

    static /* synthetic */ zzhmq zzd(zzhfd zzhfdVar, zzhdi zzhdiVar) {
        zzhqk zzhqkVarZzd = zzhql.zzd();
        byte[] bArrZzc = zzhfdVar.zze().zzc(zzhdiVar);
        zzhqkVarZzd.zza(zzibz.zzs(bArrZzc, 0, bArrZzc.length));
        return zzhmq.zza("type.googleapis.com/google.crypto.tink.AesGcmSivKey", ((zzhql) zzhqkVarZzd.zzbu()).zzaM(), zzhrq.SYMMETRIC, zzf(zzhfdVar.zzf().zzd()), zzhfdVar.zzb());
    }

    static /* synthetic */ zzhfd zze(zzhmq zzhmqVar, zzhdi zzhdiVar) throws GeneralSecurityException {
        if (!zzhmqVar.zzg().equals("type.googleapis.com/google.crypto.tink.AesGcmSivKey")) {
            throw new IllegalArgumentException("Wrong type URL in call to AesGcmSivProtoSerialization.parseKey");
        }
        try {
            zzhql zzhqlVarZzc = zzhql.zzc(zzhmqVar.zzb(), zzicn.zza());
            if (zzhqlVarZzc.zza() != 0) {
                throw new GeneralSecurityException("Only version 0 keys are accepted");
            }
            zzhfi zzhfiVarZzb = zzhfk.zzb();
            zzhfiVarZzb.zza(zzhqlVarZzc.zzb().zzb());
            zzhfiVarZzb.zzb(zzg(zzhmqVar.zzd()));
            zzhfk zzhfkVarZzc = zzhfiVarZzb.zzc();
            zzhfc zzhfcVarZzd = zzhfd.zzd();
            zzhfcVarZzd.zza(zzhfkVarZzc);
            zzhfcVarZzd.zzb(zziaa.zza(zzhqlVarZzc.zzb().zzz(), zzhdiVar));
            zzhfcVarZzd.zzc(zzhmqVar.zze());
            return zzhfcVarZzd.zzd();
        } catch (zzids unused) {
            throw new GeneralSecurityException("Parsing AesGcmSivKey failed");
        }
    }

    private static zzhsn zzf(zzhfj zzhfjVar) throws GeneralSecurityException {
        if (zzhfj.zza.equals(zzhfjVar)) {
            return zzhsn.TINK;
        }
        if (zzhfj.zzb.equals(zzhfjVar)) {
            return zzhsn.CRUNCHY;
        }
        if (zzhfj.zzc.equals(zzhfjVar)) {
            return zzhsn.RAW;
        }
        String strValueOf = String.valueOf(zzhfjVar);
        String.valueOf(strValueOf);
        throw new GeneralSecurityException("Unable to serialize variant: ".concat(String.valueOf(strValueOf)));
    }

    private static zzhfj zzg(zzhsn zzhsnVar) throws GeneralSecurityException {
        int iOrdinal = zzhsnVar.ordinal();
        if (iOrdinal == 1) {
            return zzhfj.zza;
        }
        if (iOrdinal != 2) {
            if (iOrdinal == 3) {
                return zzhfj.zzc;
            }
            if (iOrdinal != 4) {
                int iZza = zzhsnVar.zza();
                StringBuilder sb = new StringBuilder(String.valueOf(iZza).length() + 34);
                sb.append("Unable to parse OutputPrefixType: ");
                sb.append(iZza);
                throw new GeneralSecurityException(sb.toString());
            }
        }
        return zzhfj.zzb;
    }
}
