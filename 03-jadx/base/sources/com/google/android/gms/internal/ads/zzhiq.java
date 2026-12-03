package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhiq {
    public static final /* synthetic */ int zza = 0;
    private static final zzhzy zzb;
    private static final zzhmc zzc;
    private static final zzhlz zzd;
    private static final zzhkx zze;
    private static final zzhku zzf;

    static {
        zzhzy zzhzyVarZza = zzhnc.zza("type.googleapis.com/google.crypto.tink.ChaCha20Poly1305Key");
        zzb = zzhzyVarZza;
        zzc = zzhmc.zzd(zzhip.zza, zzhfq.class, zzhmr.class);
        zzd = zzhlz.zzd(zzhim.zza, zzhzyVarZza, zzhmr.class);
        zze = zzhkx.zzd(zzhin.zza, zzhfl.class, zzhmq.class);
        zzf = zzhku.zzd(zzhio.zza, zzhzyVarZza, zzhmq.class);
    }

    public static void zza(zzhlv zzhlvVar) throws GeneralSecurityException {
        zzhlvVar.zzd(zzc);
        zzhlvVar.zze(zzd);
        zzhlvVar.zzb(zze);
        zzhlvVar.zzc(zzf);
    }

    static /* synthetic */ zzhmr zzb(zzhfq zzhfqVar) {
        zzhrt zzhrtVarZze = zzhru.zze();
        zzhrtVarZze.zza("type.googleapis.com/google.crypto.tink.ChaCha20Poly1305Key");
        zzhrtVarZze.zzb(zzhqr.zzb().zzaM());
        zzhrtVarZze.zzc(zzf(zzhfqVar.zzc()));
        return zzhmr.zza((zzhru) zzhrtVarZze.zzbu());
    }

    static /* synthetic */ zzhfq zzc(zzhmr zzhmrVar) throws GeneralSecurityException {
        if (!zzhmrVar.zzc().zza().equals("type.googleapis.com/google.crypto.tink.ChaCha20Poly1305Key")) {
            String strZza = zzhmrVar.zzc().zza();
            String.valueOf(strZza);
            throw new IllegalArgumentException("Wrong type URL in call to ChaCha20Poly1305ProtoSerialization.parseParameters: ".concat(String.valueOf(strZza)));
        }
        try {
            zzhqr.zza(zzhmrVar.zzc().zzb(), zzicn.zza());
            return zzhfq.zzb(zzg(zzhmrVar.zzc().zzc()));
        } catch (zzids e) {
            throw new GeneralSecurityException("Parsing ChaCha20Poly1305Parameters failed: ", e);
        }
    }

    static /* synthetic */ zzhmq zzd(zzhfl zzhflVar, zzhdi zzhdiVar) {
        zzhqo zzhqoVarZzd = zzhqp.zzd();
        byte[] bArrZzc = zzhflVar.zze().zzc(zzhdiVar);
        zzhqoVarZzd.zza(zzibz.zzs(bArrZzc, 0, bArrZzc.length));
        return zzhmq.zza("type.googleapis.com/google.crypto.tink.ChaCha20Poly1305Key", ((zzhqp) zzhqoVarZzd.zzbu()).zzaM(), zzhrq.SYMMETRIC, zzf(zzhflVar.zzf().zzc()), zzhflVar.zzb());
    }

    static /* synthetic */ zzhfl zze(zzhmq zzhmqVar, zzhdi zzhdiVar) throws GeneralSecurityException {
        if (!zzhmqVar.zzg().equals("type.googleapis.com/google.crypto.tink.ChaCha20Poly1305Key")) {
            throw new IllegalArgumentException("Wrong type URL in call to ChaCha20Poly1305ProtoSerialization.parseKey");
        }
        try {
            zzhqp zzhqpVarZzc = zzhqp.zzc(zzhmqVar.zzb(), zzicn.zza());
            if (zzhqpVarZzc.zza() == 0) {
                return zzhfl.zzd(zzg(zzhmqVar.zzd()), zziaa.zza(zzhqpVarZzc.zzb().zzz(), zzhdiVar), zzhmqVar.zze());
            }
            throw new GeneralSecurityException("Only version 0 keys are accepted");
        } catch (zzids unused) {
            throw new GeneralSecurityException("Parsing ChaCha20Poly1305Key failed");
        }
    }

    private static zzhsn zzf(zzhfp zzhfpVar) throws GeneralSecurityException {
        if (zzhfp.zza.equals(zzhfpVar)) {
            return zzhsn.TINK;
        }
        if (zzhfp.zzb.equals(zzhfpVar)) {
            return zzhsn.CRUNCHY;
        }
        if (zzhfp.zzc.equals(zzhfpVar)) {
            return zzhsn.RAW;
        }
        throw new GeneralSecurityException("Unable to serialize variant: ".concat(zzhfpVar.toString()));
    }

    private static zzhfp zzg(zzhsn zzhsnVar) throws GeneralSecurityException {
        int iOrdinal = zzhsnVar.ordinal();
        if (iOrdinal == 1) {
            return zzhfp.zza;
        }
        if (iOrdinal != 2) {
            if (iOrdinal == 3) {
                return zzhfp.zzc;
            }
            if (iOrdinal != 4) {
                int iZza = zzhsnVar.zza();
                StringBuilder sb = new StringBuilder(String.valueOf(iZza).length() + 34);
                sb.append("Unable to parse OutputPrefixType: ");
                sb.append(iZza);
                throw new GeneralSecurityException(sb.toString());
            }
        }
        return zzhfp.zzb;
    }
}
