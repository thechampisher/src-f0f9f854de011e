package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhjl {
    public static final /* synthetic */ int zza = 0;
    private static final zzhzy zzb;
    private static final zzhmc zzc;
    private static final zzhlz zzd;
    private static final zzhkx zze;
    private static final zzhku zzf;

    static {
        zzhzy zzhzyVarZza = zzhnc.zza("type.googleapis.com/google.crypto.tink.XChaCha20Poly1305Key");
        zzb = zzhzyVarZza;
        zzc = zzhmc.zzd(zzhjk.zza, zzhhm.class, zzhmr.class);
        zzd = zzhlz.zzd(zzhjh.zza, zzhzyVarZza, zzhmr.class);
        zze = zzhkx.zzd(zzhji.zza, zzhhg.class, zzhmq.class);
        zzf = zzhku.zzd(zzhjj.zza, zzhzyVarZza, zzhmq.class);
    }

    public static void zza(zzhlv zzhlvVar) throws GeneralSecurityException {
        zzhlvVar.zzd(zzc);
        zzhlvVar.zze(zzd);
        zzhlvVar.zzb(zze);
        zzhlvVar.zzc(zzf);
    }

    static /* synthetic */ zzhmr zzb(zzhhm zzhhmVar) {
        zzhrt zzhrtVarZze = zzhru.zze();
        zzhrtVarZze.zza("type.googleapis.com/google.crypto.tink.XChaCha20Poly1305Key");
        zzhrtVarZze.zzb(zzhtp.zzc().zzaM());
        zzhrtVarZze.zzc(zzf(zzhhmVar.zzc()));
        return zzhmr.zza((zzhru) zzhrtVarZze.zzbu());
    }

    static /* synthetic */ zzhhm zzc(zzhmr zzhmrVar) throws GeneralSecurityException {
        if (!zzhmrVar.zzc().zza().equals("type.googleapis.com/google.crypto.tink.XChaCha20Poly1305Key")) {
            String strZza = zzhmrVar.zzc().zza();
            String.valueOf(strZza);
            throw new IllegalArgumentException("Wrong type URL in call to XChaCha20Poly1305ProtoSerialization.parseParameters: ".concat(String.valueOf(strZza)));
        }
        try {
            if (zzhtp.zzb(zzhmrVar.zzc().zzb(), zzicn.zza()).zza() == 0) {
                return zzhhm.zzb(zzg(zzhmrVar.zzc().zzc()));
            }
            throw new GeneralSecurityException("Only version 0 parameters are accepted");
        } catch (zzids e) {
            throw new GeneralSecurityException("Parsing XChaCha20Poly1305Parameters failed: ", e);
        }
    }

    static /* synthetic */ zzhmq zzd(zzhhg zzhhgVar, zzhdi zzhdiVar) {
        zzhtm zzhtmVarZzd = zzhtn.zzd();
        byte[] bArrZzc = zzhhgVar.zze().zzc(zzhdiVar);
        zzhtmVarZzd.zza(zzibz.zzs(bArrZzc, 0, bArrZzc.length));
        return zzhmq.zza("type.googleapis.com/google.crypto.tink.XChaCha20Poly1305Key", ((zzhtn) zzhtmVarZzd.zzbu()).zzaM(), zzhrq.SYMMETRIC, zzf(zzhhgVar.zzf().zzc()), zzhhgVar.zzb());
    }

    static /* synthetic */ zzhhg zze(zzhmq zzhmqVar, zzhdi zzhdiVar) throws GeneralSecurityException {
        if (!zzhmqVar.zzg().equals("type.googleapis.com/google.crypto.tink.XChaCha20Poly1305Key")) {
            throw new IllegalArgumentException("Wrong type URL in call to XChaCha20Poly1305ProtoSerialization.parseKey");
        }
        try {
            zzhtn zzhtnVarZzc = zzhtn.zzc(zzhmqVar.zzb(), zzicn.zza());
            if (zzhtnVarZzc.zza() == 0) {
                return zzhhg.zzd(zzg(zzhmqVar.zzd()), zziaa.zza(zzhtnVarZzc.zzb().zzz(), zzhdiVar), zzhmqVar.zze());
            }
            throw new GeneralSecurityException("Only version 0 keys are accepted");
        } catch (zzids unused) {
            throw new GeneralSecurityException("Parsing XChaCha20Poly1305Key failed");
        }
    }

    private static zzhsn zzf(zzhhl zzhhlVar) throws GeneralSecurityException {
        if (zzhhl.zza.equals(zzhhlVar)) {
            return zzhsn.TINK;
        }
        if (zzhhl.zzb.equals(zzhhlVar)) {
            return zzhsn.CRUNCHY;
        }
        if (zzhhl.zzc.equals(zzhhlVar)) {
            return zzhsn.RAW;
        }
        throw new GeneralSecurityException("Unable to serialize variant: ".concat(zzhhlVar.toString()));
    }

    private static zzhhl zzg(zzhsn zzhsnVar) throws GeneralSecurityException {
        int iOrdinal = zzhsnVar.ordinal();
        if (iOrdinal == 1) {
            return zzhhl.zza;
        }
        if (iOrdinal != 2) {
            if (iOrdinal == 3) {
                return zzhhl.zzc;
            }
            if (iOrdinal != 4) {
                int iZza = zzhsnVar.zza();
                StringBuilder sb = new StringBuilder(String.valueOf(iZza).length() + 34);
                sb.append("Unable to parse OutputPrefixType: ");
                sb.append(iZza);
                throw new GeneralSecurityException(sb.toString());
            }
        }
        return zzhhl.zzb;
    }
}
