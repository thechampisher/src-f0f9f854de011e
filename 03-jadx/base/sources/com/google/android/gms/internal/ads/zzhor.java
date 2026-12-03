package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhor {
    public static final /* synthetic */ int zza = 0;
    private static final zzhzy zzb;
    private static final zzhmc zzc;
    private static final zzhlz zzd;
    private static final zzhkx zze;
    private static final zzhku zzf;

    static {
        zzhzy zzhzyVarZza = zzhnc.zza("type.googleapis.com/google.crypto.tink.AesCmacKey");
        zzb = zzhzyVarZza;
        zzc = zzhmc.zzd(zzhoq.zza, zzhnl.class, zzhmr.class);
        zzd = zzhlz.zzd(zzhon.zza, zzhzyVarZza, zzhmr.class);
        zze = zzhkx.zzd(zzhoo.zza, zzhne.class, zzhmq.class);
        zzf = zzhku.zzd(zzhop.zza, zzhzyVarZza, zzhmq.class);
    }

    public static void zza(zzhlv zzhlvVar) throws GeneralSecurityException {
        zzhlvVar.zzd(zzc);
        zzhlvVar.zze(zzd);
        zzhlvVar.zzb(zze);
        zzhlvVar.zzc(zzf);
    }

    static /* synthetic */ zzhmr zzb(zzhnl zzhnlVar) {
        zzhrt zzhrtVarZze = zzhru.zze();
        zzhrtVarZze.zza("type.googleapis.com/google.crypto.tink.AesCmacKey");
        zzhpm zzhpmVarZzd = zzhpn.zzd();
        zzhpmVarZzd.zzb(zzh(zzhnlVar));
        zzhpmVarZzd.zza(zzhnlVar.zzc());
        zzhrtVarZze.zzb(((zzhpn) zzhpmVarZzd.zzbu()).zzaM());
        zzhrtVarZze.zzc(zzf(zzhnlVar.zzf()));
        return zzhmr.zza((zzhru) zzhrtVarZze.zzbu());
    }

    static /* synthetic */ zzhnl zzc(zzhmr zzhmrVar) throws GeneralSecurityException {
        if (!zzhmrVar.zzc().zza().equals("type.googleapis.com/google.crypto.tink.AesCmacKey")) {
            String strZza = zzhmrVar.zzc().zza();
            String.valueOf(strZza);
            throw new IllegalArgumentException("Wrong type URL in call to AesCmacProtoSerialization.parseParameters: ".concat(String.valueOf(strZza)));
        }
        try {
            zzhpn zzhpnVarZzc = zzhpn.zzc(zzhmrVar.zzc().zzb(), zzicn.zza());
            zzhnj zzhnjVarZzb = zzhnl.zzb();
            zzhnjVarZzb.zza(zzhpnVarZzc.zza());
            zzhnjVarZzb.zzb(zzhpnVarZzc.zzb().zza());
            zzhnjVarZzb.zzc(zzg(zzhmrVar.zzc().zzc()));
            return zzhnjVarZzb.zzd();
        } catch (zzids e) {
            throw new GeneralSecurityException("Parsing AesCmacParameters failed: ", e);
        }
    }

    static /* synthetic */ zzhmq zzd(zzhne zzhneVar, zzhdi zzhdiVar) {
        zzhpk zzhpkVarZze = zzhpl.zze();
        zzhpkVarZze.zzb(zzh(zzhneVar.zzf()));
        byte[] bArrZzc = zzhneVar.zzd().zzc(zzhdiVar);
        zzhpkVarZze.zza(zzibz.zzs(bArrZzc, 0, bArrZzc.length));
        return zzhmq.zza("type.googleapis.com/google.crypto.tink.AesCmacKey", ((zzhpl) zzhpkVarZze.zzbu()).zzaM(), zzhrq.SYMMETRIC, zzf(zzhneVar.zzf().zzf()), zzhneVar.zzb());
    }

    static /* synthetic */ zzhne zze(zzhmq zzhmqVar, zzhdi zzhdiVar) throws GeneralSecurityException {
        if (!zzhmqVar.zzg().equals("type.googleapis.com/google.crypto.tink.AesCmacKey")) {
            throw new IllegalArgumentException("Wrong type URL in call to AesCmacProtoSerialization.parseKey");
        }
        try {
            zzhpl zzhplVarZzd = zzhpl.zzd(zzhmqVar.zzb(), zzicn.zza());
            if (zzhplVarZzd.zza() != 0) {
                throw new GeneralSecurityException("Only version 0 keys are accepted");
            }
            zzhnj zzhnjVarZzb = zzhnl.zzb();
            zzhnjVarZzb.zza(zzhplVarZzd.zzb().zzb());
            zzhnjVarZzb.zzb(zzhplVarZzd.zzc().zza());
            zzhnjVarZzb.zzc(zzg(zzhmqVar.zzd()));
            zzhnl zzhnlVarZzd = zzhnjVarZzb.zzd();
            zzhnd zzhndVarZzc = zzhne.zzc();
            zzhndVarZzc.zza(zzhnlVarZzd);
            zzhndVarZzc.zzb(zziaa.zza(zzhplVarZzd.zzb().zzz(), zzhdiVar));
            zzhndVarZzc.zzc(zzhmqVar.zze());
            return zzhndVarZzc.zzd();
        } catch (zzids | IllegalArgumentException unused) {
            throw new GeneralSecurityException("Parsing AesCmacKey failed");
        }
    }

    private static zzhsn zzf(zzhnk zzhnkVar) throws GeneralSecurityException {
        if (zzhnk.zza.equals(zzhnkVar)) {
            return zzhsn.TINK;
        }
        if (zzhnk.zzb.equals(zzhnkVar)) {
            return zzhsn.CRUNCHY;
        }
        if (zzhnk.zzd.equals(zzhnkVar)) {
            return zzhsn.RAW;
        }
        if (zzhnk.zzc.equals(zzhnkVar)) {
            return zzhsn.LEGACY;
        }
        String strValueOf = String.valueOf(zzhnkVar);
        String.valueOf(strValueOf);
        throw new GeneralSecurityException("Unable to serialize variant: ".concat(String.valueOf(strValueOf)));
    }

    private static zzhnk zzg(zzhsn zzhsnVar) throws GeneralSecurityException {
        int iOrdinal = zzhsnVar.ordinal();
        if (iOrdinal == 1) {
            return zzhnk.zza;
        }
        if (iOrdinal == 2) {
            return zzhnk.zzc;
        }
        if (iOrdinal == 3) {
            return zzhnk.zzd;
        }
        if (iOrdinal == 4) {
            return zzhnk.zzb;
        }
        int iZza = zzhsnVar.zza();
        StringBuilder sb = new StringBuilder(String.valueOf(iZza).length() + 34);
        sb.append("Unable to parse OutputPrefixType: ");
        sb.append(iZza);
        throw new GeneralSecurityException(sb.toString());
    }

    private static zzhpp zzh(zzhnl zzhnlVar) {
        zzhpo zzhpoVarZzb = zzhpp.zzb();
        zzhpoVarZzb.zza(zzhnlVar.zzd());
        return (zzhpp) zzhpoVarZzb.zzbu();
    }
}
