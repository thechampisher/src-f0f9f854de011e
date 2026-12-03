package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhjf {
    public static final /* synthetic */ int zza = 0;
    private static final zzhzy zzb;
    private static final zzhmc zzc;
    private static final zzhlz zzd;
    private static final zzhkx zze;
    private static final zzhku zzf;

    static {
        zzhzy zzhzyVarZza = zzhnc.zza("type.googleapis.com/google.crypto.tink.XAesGcmKey");
        zzb = zzhzyVarZza;
        zzc = zzhmc.zzd(zzhje.zza, zzhhf.class, zzhmr.class);
        zzd = zzhlz.zzd(zzhjb.zza, zzhzyVarZza, zzhmr.class);
        zze = zzhkx.zzd(zzhjc.zza, zzhha.class, zzhmq.class);
        zzf = zzhku.zzd(zzhjd.zza, zzhzyVarZza, zzhmq.class);
    }

    public static void zza(zzhlv zzhlvVar) throws GeneralSecurityException {
        zzhlvVar.zzd(zzc);
        zzhlvVar.zze(zzd);
        zzhlvVar.zzb(zze);
        zzhlvVar.zzc(zzf);
    }

    static /* synthetic */ zzhmr zzb(zzhhf zzhhfVar) {
        zzhrt zzhrtVarZze = zzhru.zze();
        zzhrtVarZze.zza("type.googleapis.com/google.crypto.tink.XAesGcmKey");
        zzhti zzhtiVarZzd = zzhtj.zzd();
        zzhtk zzhtkVarZzb = zzhtl.zzb();
        zzhtkVarZzb.zza(zzhhfVar.zzd());
        zzhtiVarZzd.zza((zzhtl) zzhtkVarZzb.zzbu());
        zzhrtVarZze.zzb(((zzhtj) zzhtiVarZzd.zzbu()).zzaM());
        zzhrtVarZze.zzc(zzf(zzhhfVar.zzc()));
        return zzhmr.zza((zzhru) zzhrtVarZze.zzbu());
    }

    static /* synthetic */ zzhhf zzc(zzhmr zzhmrVar) throws GeneralSecurityException {
        if (!zzhmrVar.zzc().zza().equals("type.googleapis.com/google.crypto.tink.XAesGcmKey")) {
            String strZza = zzhmrVar.zzc().zza();
            String.valueOf(strZza);
            throw new IllegalArgumentException("Wrong type URL in call to XAesGcmProtoSerialization.parseParameters: ".concat(String.valueOf(strZza)));
        }
        try {
            zzhtj zzhtjVarZzc = zzhtj.zzc(zzhmrVar.zzc().zzb(), zzicn.zza());
            if (zzhtjVarZzc.zza() == 0) {
                return zzhhf.zzb(zzg(zzhmrVar.zzc().zzc()), zzhtjVarZzc.zzb().zza());
            }
            throw new GeneralSecurityException("Only version 0 parameters are accepted");
        } catch (zzids e) {
            throw new GeneralSecurityException("Parsing XAesGcmParameters failed: ", e);
        }
    }

    static /* synthetic */ zzhmq zzd(zzhha zzhhaVar, zzhdi zzhdiVar) {
        zzhtg zzhtgVarZze = zzhth.zze();
        byte[] bArrZzc = zzhhaVar.zze().zzc(zzhdiVar);
        zzhtgVarZze.zzb(zzibz.zzs(bArrZzc, 0, bArrZzc.length));
        zzhtk zzhtkVarZzb = zzhtl.zzb();
        zzhtkVarZzb.zza(zzhhaVar.zzf().zzd());
        zzhtgVarZze.zza((zzhtl) zzhtkVarZzb.zzbu());
        return zzhmq.zza("type.googleapis.com/google.crypto.tink.XAesGcmKey", ((zzhth) zzhtgVarZze.zzbu()).zzaM(), zzhrq.SYMMETRIC, zzf(zzhhaVar.zzf().zzc()), zzhhaVar.zzb());
    }

    static /* synthetic */ zzhha zze(zzhmq zzhmqVar, zzhdi zzhdiVar) throws GeneralSecurityException {
        if (!zzhmqVar.zzg().equals("type.googleapis.com/google.crypto.tink.XAesGcmKey")) {
            throw new IllegalArgumentException("Wrong type URL in call to XAesGcmProtoSerialization.parseKey");
        }
        try {
            zzhth zzhthVarZzd = zzhth.zzd(zzhmqVar.zzb(), zzicn.zza());
            if (zzhthVarZzd.zza() != 0) {
                throw new GeneralSecurityException("Only version 0 keys are accepted");
            }
            if (zzhthVarZzd.zzc().zzb() == 32) {
                return zzhha.zzd(zzhhf.zzb(zzg(zzhmqVar.zzd()), zzhthVarZzd.zzb().zza()), zziaa.zza(zzhthVarZzd.zzc().zzz(), zzhdiVar), zzhmqVar.zze());
            }
            throw new GeneralSecurityException("Only 32 byte key size is accepted");
        } catch (zzids unused) {
            throw new GeneralSecurityException("Parsing XAesGcmKey failed");
        }
    }

    private static zzhsn zzf(zzhhe zzhheVar) throws GeneralSecurityException {
        if (Objects.equals(zzhheVar, zzhhe.zza)) {
            return zzhsn.TINK;
        }
        if (Objects.equals(zzhheVar, zzhhe.zzb)) {
            return zzhsn.RAW;
        }
        throw new GeneralSecurityException("Unable to serialize variant: ".concat(zzhheVar.toString()));
    }

    private static zzhhe zzg(zzhsn zzhsnVar) throws GeneralSecurityException {
        int iOrdinal = zzhsnVar.ordinal();
        if (iOrdinal == 1) {
            return zzhhe.zza;
        }
        if (iOrdinal == 3) {
            return zzhhe.zzb;
        }
        int iZza = zzhsnVar.zza();
        StringBuilder sb = new StringBuilder(String.valueOf(iZza).length() + 34);
        sb.append("Unable to parse OutputPrefixType: ");
        sb.append(iZza);
        throw new GeneralSecurityException(sb.toString());
    }
}
