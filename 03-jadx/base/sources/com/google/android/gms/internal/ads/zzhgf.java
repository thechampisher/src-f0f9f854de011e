package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzhgf {
    public static final /* synthetic */ int zza = 0;
    private static final zzhzy zzb;
    private static final zzhmc zzc;
    private static final zzhlz zzd;
    private static final zzhkx zze;
    private static final zzhku zzf;

    static {
        zzhzy zzhzyVarZza = zzhnc.zza("type.googleapis.com/google.crypto.tink.KmsAeadKey");
        zzb = zzhzyVarZza;
        zzc = zzhmc.zzd(zzhge.zza, zzhga.class, zzhmr.class);
        zzd = zzhlz.zzd(zzhgb.zza, zzhzyVarZza, zzhmr.class);
        zze = zzhkx.zzd(zzhgc.zza, zzhfy.class, zzhmq.class);
        zzf = zzhku.zzd(zzhgd.zza, zzhzyVarZza, zzhmq.class);
    }

    public static void zza(zzhlv zzhlvVar) throws GeneralSecurityException {
        zzhlvVar.zzd(zzc);
        zzhlvVar.zze(zzd);
        zzhlvVar.zzb(zze);
        zzhlvVar.zzc(zzf);
    }

    static /* synthetic */ zzhmr zzb(zzhga zzhgaVar) {
        zzhrt zzhrtVarZze = zzhru.zze();
        zzhrtVarZze.zza("type.googleapis.com/google.crypto.tink.KmsAeadKey");
        zzhsh zzhshVarZzc = zzhsi.zzc();
        zzhshVarZzc.zza(zzhgaVar.zzc());
        zzhrtVarZze.zzb(((zzhsi) zzhshVarZzc.zzbu()).zzaM());
        zzhrtVarZze.zzc(zzf(zzhgaVar.zzd()));
        return zzhmr.zza((zzhru) zzhrtVarZze.zzbu());
    }

    static /* synthetic */ zzhga zzc(zzhmr zzhmrVar) throws GeneralSecurityException {
        if (zzhmrVar.zzc().zza().equals("type.googleapis.com/google.crypto.tink.KmsAeadKey")) {
            try {
                return zzhga.zzb(zzhsi.zzb(zzhmrVar.zzc().zzb(), zzicn.zza()).zza(), zzg(zzhmrVar.zzc().zzc()));
            } catch (zzids e) {
                throw new GeneralSecurityException("Parsing KmsAeadKeyFormat failed: ", e);
            }
        }
        String strZza = zzhmrVar.zzc().zza();
        String.valueOf(strZza);
        throw new IllegalArgumentException("Wrong type URL in call to LegacyKmsAeadProtoSerialization.parseParameters: ".concat(String.valueOf(strZza)));
    }

    static /* synthetic */ zzhmq zzd(zzhfy zzhfyVar, zzhdi zzhdiVar) {
        zzhsf zzhsfVarZzd = zzhsg.zzd();
        zzhsh zzhshVarZzc = zzhsi.zzc();
        zzhshVarZzc.zza(zzhfyVar.zze().zzc());
        zzhsfVarZzd.zza((zzhsi) zzhshVarZzc.zzbu());
        return zzhmq.zza("type.googleapis.com/google.crypto.tink.KmsAeadKey", ((zzhsg) zzhsfVarZzd.zzbu()).zzaM(), zzhrq.REMOTE, zzf(zzhfyVar.zze().zzd()), zzhfyVar.zzb());
    }

    static /* synthetic */ zzhfy zze(zzhmq zzhmqVar, zzhdi zzhdiVar) throws GeneralSecurityException {
        if (!zzhmqVar.zzg().equals("type.googleapis.com/google.crypto.tink.KmsAeadKey")) {
            throw new IllegalArgumentException("Wrong type URL in call to LegacyKmsAeadProtoSerialization.parseKey");
        }
        try {
            zzhsg zzhsgVarZzc = zzhsg.zzc(zzhmqVar.zzb(), zzicn.zza());
            if (zzhsgVarZzc.zza() == 0) {
                return zzhfy.zzd(zzhga.zzb(zzhsgVarZzc.zzb().zza(), zzg(zzhmqVar.zzd())), zzhmqVar.zze());
            }
            String strValueOf = String.valueOf(zzhsgVarZzc);
            StringBuilder sb = new StringBuilder(String.valueOf(strValueOf).length() + 49);
            sb.append("KmsAeadKey are only accepted with version 0, got ");
            sb.append(strValueOf);
            throw new GeneralSecurityException(sb.toString());
        } catch (zzids e) {
            throw new GeneralSecurityException("Parsing KmsAeadKey failed: ", e);
        }
    }

    private static zzhsn zzf(zzhfz zzhfzVar) throws GeneralSecurityException {
        if (zzhfz.zza.equals(zzhfzVar)) {
            return zzhsn.TINK;
        }
        if (zzhfz.zzb.equals(zzhfzVar)) {
            return zzhsn.RAW;
        }
        throw new GeneralSecurityException("Unable to serialize variant: ".concat(zzhfzVar.toString()));
    }

    private static zzhfz zzg(zzhsn zzhsnVar) throws GeneralSecurityException {
        int iOrdinal = zzhsnVar.ordinal();
        if (iOrdinal == 1) {
            return zzhfz.zza;
        }
        if (iOrdinal == 3) {
            return zzhfz.zzb;
        }
        int iZza = zzhsnVar.zza();
        StringBuilder sb = new StringBuilder(String.valueOf(iZza).length() + 34);
        sb.append("Unable to parse OutputPrefixType: ");
        sb.append(iZza);
        throw new GeneralSecurityException(sb.toString());
    }
}
