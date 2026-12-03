package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhgp {
    public static final /* synthetic */ int zza = 0;
    private static final zzhzy zzb;
    private static final zzhmc zzc;
    private static final zzhlz zzd;
    private static final zzhkx zze;
    private static final zzhku zzf;

    static {
        zzhzy zzhzyVarZza = zzhnc.zza("type.googleapis.com/google.crypto.tink.KmsEnvelopeAeadKey");
        zzb = zzhzyVarZza;
        zzc = zzhmc.zzd(zzhgo.zza, zzhgk.class, zzhmr.class);
        zzd = zzhlz.zzd(zzhgl.zza, zzhzyVarZza, zzhmr.class);
        zze = zzhkx.zzd(zzhgm.zza, zzhgg.class, zzhmq.class);
        zzf = zzhku.zzd(zzhgn.zza, zzhzyVarZza, zzhmq.class);
    }

    public static void zza(zzhlv zzhlvVar) throws GeneralSecurityException {
        zzhlvVar.zzd(zzc);
        zzhlvVar.zze(zzd);
        zzhlvVar.zzb(zze);
        zzhlvVar.zzc(zzf);
    }

    static /* synthetic */ zzhmr zzb(zzhgk zzhgkVar) {
        zzhrt zzhrtVarZze = zzhru.zze();
        zzhrtVarZze.zza("type.googleapis.com/google.crypto.tink.KmsEnvelopeAeadKey");
        zzhrtVarZze.zzb(zzg(zzhgkVar).zzaM());
        zzhrtVarZze.zzc(zzf(zzhgkVar.zzc()));
        return zzhmr.zza((zzhru) zzhrtVarZze.zzbu());
    }

    static /* synthetic */ zzhgk zzc(zzhmr zzhmrVar) throws GeneralSecurityException {
        if (!zzhmrVar.zzc().zza().equals("type.googleapis.com/google.crypto.tink.KmsEnvelopeAeadKey")) {
            String strZza = zzhmrVar.zzc().zza();
            String.valueOf(strZza);
            throw new IllegalArgumentException("Wrong type URL in call to LegacyKmsEnvelopeAeadProtoSerialization.parseParameters: ".concat(String.valueOf(strZza)));
        }
        try {
            return zzh(zzhsm.zzc(zzhmrVar.zzc().zzb(), zzicn.zza()), zzhmrVar.zzc().zzc());
        } catch (zzids e) {
            throw new GeneralSecurityException("Parsing KmsEnvelopeAeadKeyFormat failed: ", e);
        }
    }

    static /* synthetic */ zzhmq zzd(zzhgg zzhggVar, zzhdi zzhdiVar) {
        zzhsj zzhsjVarZzd = zzhsk.zzd();
        zzhsjVarZzd.zza(zzg(zzhggVar.zze()));
        return zzhmq.zza("type.googleapis.com/google.crypto.tink.KmsEnvelopeAeadKey", ((zzhsk) zzhsjVarZzd.zzbu()).zzaM(), zzhrq.REMOTE, zzf(zzhggVar.zze().zzc()), zzhggVar.zzb());
    }

    static /* synthetic */ zzhgg zze(zzhmq zzhmqVar, zzhdi zzhdiVar) throws GeneralSecurityException {
        if (!zzhmqVar.zzg().equals("type.googleapis.com/google.crypto.tink.KmsEnvelopeAeadKey")) {
            throw new IllegalArgumentException("Wrong type URL in call to LegacyKmsEnvelopeAeadProtoSerialization.parseKey");
        }
        try {
            zzhsk zzhskVarZzc = zzhsk.zzc(zzhmqVar.zzb(), zzicn.zza());
            if (zzhskVarZzc.zza() == 0) {
                return zzhgg.zzd(zzh(zzhskVarZzc.zzb(), zzhmqVar.zzd()), zzhmqVar.zze());
            }
            String strValueOf = String.valueOf(zzhskVarZzc);
            StringBuilder sb = new StringBuilder(String.valueOf(strValueOf).length() + 58);
            sb.append("KmsEnvelopeAeadKeys are only accepted with version 0, got ");
            sb.append(strValueOf);
            throw new GeneralSecurityException(sb.toString());
        } catch (zzids e) {
            throw new GeneralSecurityException("Parsing KmsEnvelopeAeadKey failed: ", e);
        }
    }

    private static zzhsn zzf(zzhgj zzhgjVar) throws GeneralSecurityException {
        if (zzhgj.zza.equals(zzhgjVar)) {
            return zzhsn.TINK;
        }
        if (zzhgj.zzb.equals(zzhgjVar)) {
            return zzhsn.RAW;
        }
        String strValueOf = String.valueOf(zzhgjVar);
        String.valueOf(strValueOf);
        throw new GeneralSecurityException("Unable to serialize variant: ".concat(String.valueOf(strValueOf)));
    }

    private static zzhsm zzg(zzhgk zzhgkVar) throws GeneralSecurityException {
        try {
            zzhru zzhruVarZzd = zzhru.zzd(zzhdk.zza(zzhgkVar.zzd()), zzicn.zza());
            zzhsl zzhslVarZzd = zzhsm.zzd();
            zzhslVarZzd.zza(zzhgkVar.zzb());
            zzhslVarZzd.zzb(zzhruVarZzd);
            return (zzhsm) zzhslVarZzd.zzbu();
        } catch (zzids e) {
            throw new GeneralSecurityException("Parsing KmsEnvelopeAeadKeyFormat failed: ", e);
        }
    }

    private static zzhgk zzh(zzhsm zzhsmVar, zzhsn zzhsnVar) throws GeneralSecurityException {
        zzhgi zzhgiVar;
        zzhgj zzhgjVar;
        zzhrt zzhrtVarZze = zzhru.zze();
        zzhrtVarZze.zza(zzhsmVar.zzb().zza());
        zzhrtVarZze.zzb(zzhsmVar.zzb().zzb());
        zzhrtVarZze.zzc(zzhsn.RAW);
        zzhde zzhdeVarZzb = zzhdk.zzb(((zzhru) zzhrtVarZze.zzbu()).zzaN());
        if (zzhdeVarZzb instanceof zzhfb) {
            zzhgiVar = zzhgi.zza;
        } else if (zzhdeVarZzb instanceof zzhfq) {
            zzhgiVar = zzhgi.zzc;
        } else if (zzhdeVarZzb instanceof zzhhm) {
            zzhgiVar = zzhgi.zzb;
        } else if (zzhdeVarZzb instanceof zzhek) {
            zzhgiVar = zzhgi.zzd;
        } else if (zzhdeVarZzb instanceof zzhes) {
            zzhgiVar = zzhgi.zze;
        } else {
            if (!(zzhdeVarZzb instanceof zzhfk)) {
                throw new GeneralSecurityException("Unsupported DEK parameters when parsing ".concat(zzhdeVarZzb.toString()));
            }
            zzhgiVar = zzhgi.zzf;
        }
        zzhgh zzhghVar = new zzhgh(null);
        int iOrdinal = zzhsnVar.ordinal();
        if (iOrdinal == 1) {
            zzhgjVar = zzhgj.zza;
        } else {
            if (iOrdinal != 3) {
                int iZza = zzhsnVar.zza();
                StringBuilder sb = new StringBuilder(String.valueOf(iZza).length() + 34);
                sb.append("Unable to parse OutputPrefixType: ");
                sb.append(iZza);
                throw new GeneralSecurityException(sb.toString());
            }
            zzhgjVar = zzhgj.zzb;
        }
        zzhghVar.zza(zzhgjVar);
        zzhghVar.zzb(zzhsmVar.zza());
        zzhghVar.zzd((zzhdw) zzhdeVarZzb);
        zzhghVar.zzc(zzhgiVar);
        return zzhghVar.zze();
    }
}
