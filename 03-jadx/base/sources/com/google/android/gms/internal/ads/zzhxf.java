package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhxf {
    public static final /* synthetic */ int zza = 0;
    private static final zzhzy zzb;
    private static final zzhzy zzc;
    private static final zzhmc zzd;
    private static final zzhlz zze;
    private static final zzhkx zzf;
    private static final zzhku zzg;
    private static final zzhkx zzh;
    private static final zzhku zzi;
    private static final zzhkj zzj;

    static {
        zzhzy zzhzyVarZza = zzhnc.zza("type.googleapis.com/google.crypto.tink.Ed25519PrivateKey");
        zzb = zzhzyVarZza;
        zzhzy zzhzyVarZza2 = zzhnc.zza("type.googleapis.com/google.crypto.tink.Ed25519PublicKey");
        zzc = zzhzyVarZza2;
        zzd = zzhmc.zzd(zzhxe.zza, zzhuf.class, zzhmr.class);
        zze = zzhlz.zzd(zzhwz.zza, zzhzyVarZza, zzhmr.class);
        zzf = zzhkx.zzd(zzhxa.zza, zzhum.class, zzhmq.class);
        zzg = zzhku.zzd(zzhxb.zza, zzhzyVarZza2, zzhmq.class);
        zzh = zzhkx.zzd(zzhxc.zza, zzhug.class, zzhmq.class);
        zzi = zzhku.zzd(zzhxd.zza, zzhzyVarZza, zzhmq.class);
        zzhki zzhkiVarZza = zzhkj.zza();
        zzhkiVarZza.zza(zzhsn.RAW, zzhue.zzd);
        zzhkiVarZza.zza(zzhsn.TINK, zzhue.zza);
        zzhkiVarZza.zza(zzhsn.CRUNCHY, zzhue.zzb);
        zzhkiVarZza.zza(zzhsn.LEGACY, zzhue.zzc);
        zzj = zzhkiVarZza.zzb();
    }

    public static void zza(zzhlv zzhlvVar) throws GeneralSecurityException {
        zzhlvVar.zzd(zzd);
        zzhlvVar.zze(zze);
        zzhlvVar.zzb(zzf);
        zzhlvVar.zzc(zzg);
        zzhlvVar.zzb(zzh);
        zzhlvVar.zzc(zzi);
    }

    static /* synthetic */ zzhmr zzb(zzhuf zzhufVar) {
        zzhrt zzhrtVarZze = zzhru.zze();
        zzhrtVarZze.zza("type.googleapis.com/google.crypto.tink.Ed25519PrivateKey");
        zzhrtVarZze.zzb(zzhrc.zzc().zzaM());
        zzhrtVarZze.zzc((zzhsn) zzj.zzb(zzhufVar.zzc()));
        return zzhmr.zza((zzhru) zzhrtVarZze.zzbu());
    }

    static /* synthetic */ zzhuf zzc(zzhmr zzhmrVar) throws GeneralSecurityException {
        if (!zzhmrVar.zzc().zza().equals("type.googleapis.com/google.crypto.tink.Ed25519PrivateKey")) {
            String strZza = zzhmrVar.zzc().zza();
            String.valueOf(strZza);
            throw new IllegalArgumentException("Wrong type URL in call to Ed25519ProtoSerialization.parseParameters: ".concat(String.valueOf(strZza)));
        }
        try {
            if (zzhrc.zzb(zzhmrVar.zzc().zzb(), zzicn.zza()).zza() == 0) {
                return zzhuf.zzb((zzhue) zzj.zzc(zzhmrVar.zzc().zzc()));
            }
            throw new GeneralSecurityException("Only version 0 keys are accepted");
        } catch (zzids e) {
            throw new GeneralSecurityException("Parsing Ed25519Parameters failed: ", e);
        }
    }

    static /* synthetic */ zzhum zze(zzhmq zzhmqVar, zzhdi zzhdiVar) throws GeneralSecurityException {
        if (!zzhmqVar.zzg().equals("type.googleapis.com/google.crypto.tink.Ed25519PublicKey")) {
            String strZzg = zzhmqVar.zzg();
            String.valueOf(strZzg);
            throw new IllegalArgumentException("Wrong type URL in call to Ed25519ProtoSerialization.parsePublicKey: ".concat(String.valueOf(strZzg)));
        }
        try {
            zzhrg zzhrgVarZzc = zzhrg.zzc(zzhmqVar.zzb(), zzicn.zza());
            if (zzhrgVarZzc.zza() == 0) {
                return zzhum.zzc((zzhue) zzj.zzc(zzhmqVar.zzd()), zzhzy.zza(zzhrgVarZzc.zzb().zzz()), zzhmqVar.zze());
            }
            throw new GeneralSecurityException("Only version 0 keys are accepted");
        } catch (zzids unused) {
            throw new GeneralSecurityException("Parsing Ed25519PublicKey failed");
        }
    }

    static /* synthetic */ zzhmq zzf(zzhug zzhugVar, zzhdi zzhdiVar) {
        zzhrd zzhrdVarZze = zzhre.zze();
        zzhrdVarZze.zzb(zzh(zzhugVar.zze()));
        byte[] bArrZzc = zzhugVar.zzf().zzc(zzhdiVar);
        zzhrdVarZze.zza(zzibz.zzs(bArrZzc, 0, bArrZzc.length));
        return zzhmq.zza("type.googleapis.com/google.crypto.tink.Ed25519PrivateKey", ((zzhre) zzhrdVarZze.zzbu()).zzaM(), zzhrq.ASYMMETRIC_PRIVATE, (zzhsn) zzj.zzb(zzhugVar.zzd().zzc()), zzhugVar.zze().zzb());
    }

    static /* synthetic */ zzhug zzg(zzhmq zzhmqVar, zzhdi zzhdiVar) throws GeneralSecurityException {
        if (!zzhmqVar.zzg().equals("type.googleapis.com/google.crypto.tink.Ed25519PrivateKey")) {
            String strZzg = zzhmqVar.zzg();
            String.valueOf(strZzg);
            throw new IllegalArgumentException("Wrong type URL in call to Ed25519ProtoSerialization.parsePrivateKey: ".concat(String.valueOf(strZzg)));
        }
        try {
            zzhre zzhreVarZzd = zzhre.zzd(zzhmqVar.zzb(), zzicn.zza());
            if (zzhreVarZzd.zza() != 0) {
                throw new GeneralSecurityException("Only version 0 keys are accepted");
            }
            zzhrg zzhrgVarZzc = zzhreVarZzd.zzc();
            if (zzhrgVarZzc.zza() == 0) {
                return zzhug.zzc(zzhum.zzc((zzhue) zzj.zzc(zzhmqVar.zzd()), zzhzy.zza(zzhrgVarZzc.zzb().zzz()), zzhmqVar.zze()), zziaa.zza(zzhreVarZzd.zzb().zzz(), zzhdiVar));
            }
            throw new GeneralSecurityException("Only version 0 keys are accepted");
        } catch (zzids unused) {
            throw new GeneralSecurityException("Parsing Ed25519PrivateKey failed");
        }
    }

    private static zzhrg zzh(zzhum zzhumVar) {
        zzhrf zzhrfVarZzd = zzhrg.zzd();
        byte[] bArrZzc = zzhumVar.zzd().zzc();
        zzhrfVarZzd.zza(zzibz.zzs(bArrZzc, 0, bArrZzc.length));
        return (zzhrg) zzhrfVarZzd.zzbu();
    }
}
