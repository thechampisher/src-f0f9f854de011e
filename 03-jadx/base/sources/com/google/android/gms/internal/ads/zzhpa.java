package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhpa {
    public static final /* synthetic */ int zza = 0;
    private static final zzhzy zzb;
    private static final zzhkj zzc;
    private static final zzhkj zzd;
    private static final zzhmc zze;
    private static final zzhlz zzf;
    private static final zzhkx zzg;
    private static final zzhku zzh;

    static {
        zzhzy zzhzyVarZza = zzhnc.zza("type.googleapis.com/google.crypto.tink.HmacKey");
        zzb = zzhzyVarZza;
        zzhki zzhkiVarZza = zzhkj.zza();
        zzhkiVarZza.zza(zzhsn.RAW, zzhny.zzd);
        zzhkiVarZza.zza(zzhsn.TINK, zzhny.zza);
        zzhkiVarZza.zza(zzhsn.LEGACY, zzhny.zzc);
        zzhkiVarZza.zza(zzhsn.CRUNCHY, zzhny.zzb);
        zzc = zzhkiVarZza.zzb();
        zzhki zzhkiVarZza2 = zzhkj.zza();
        zzhkiVarZza2.zza(zzhri.SHA1, zzhnx.zza);
        zzhkiVarZza2.zza(zzhri.SHA224, zzhnx.zzb);
        zzhkiVarZza2.zza(zzhri.SHA256, zzhnx.zzc);
        zzhkiVarZza2.zza(zzhri.SHA384, zzhnx.zzd);
        zzhkiVarZza2.zza(zzhri.SHA512, zzhnx.zze);
        zzd = zzhkiVarZza2.zzb();
        zze = zzhmc.zzd(zzhoz.zza, zzhnz.class, zzhmr.class);
        zzf = zzhlz.zzd(zzhow.zza, zzhzyVarZza, zzhmr.class);
        zzg = zzhkx.zzd(zzhox.zza, zzhnq.class, zzhmq.class);
        zzh = zzhku.zzd(zzhoy.zza, zzhzyVarZza, zzhmq.class);
    }

    public static void zza(zzhlv zzhlvVar) throws GeneralSecurityException {
        zzhlvVar.zzd(zze);
        zzhlvVar.zze(zzf);
        zzhlvVar.zzb(zzg);
        zzhlvVar.zzc(zzh);
    }

    static /* synthetic */ zzhmr zzb(zzhnz zzhnzVar) {
        zzhrt zzhrtVarZze = zzhru.zze();
        zzhrtVarZze.zza("type.googleapis.com/google.crypto.tink.HmacKey");
        zzhrl zzhrlVarZze = zzhrm.zze();
        zzhrlVarZze.zza(zzf(zzhnzVar));
        zzhrlVarZze.zzb(zzhnzVar.zzc());
        zzhrtVarZze.zzb(((zzhrm) zzhrlVarZze.zzbu()).zzaM());
        zzhrtVarZze.zzc((zzhsn) zzc.zzb(zzhnzVar.zzf()));
        return zzhmr.zza((zzhru) zzhrtVarZze.zzbu());
    }

    static /* synthetic */ zzhnz zzc(zzhmr zzhmrVar) throws GeneralSecurityException {
        if (!zzhmrVar.zzc().zza().equals("type.googleapis.com/google.crypto.tink.HmacKey")) {
            String strZza = zzhmrVar.zzc().zza();
            String.valueOf(strZza);
            throw new IllegalArgumentException("Wrong type URL in call to HmacProtoSerialization.parseParameters: ".concat(String.valueOf(strZza)));
        }
        try {
            zzhrm zzhrmVarZzd = zzhrm.zzd(zzhmrVar.zzc().zzb(), zzicn.zza());
            if (zzhrmVarZzd.zzc() != 0) {
                int iZzc = zzhrmVarZzd.zzc();
                StringBuilder sb = new StringBuilder(String.valueOf(iZzc).length() + 47);
                sb.append("Parsing HmacParameters failed: unknown Version ");
                sb.append(iZzc);
                throw new GeneralSecurityException(sb.toString());
            }
            zzhnw zzhnwVarZzb = zzhnz.zzb();
            zzhnwVarZzb.zza(zzhrmVarZzd.zzb());
            zzhnwVarZzb.zzb(zzhrmVarZzd.zza().zzb());
            zzhnwVarZzb.zzd((zzhnx) zzd.zzc(zzhrmVarZzd.zza().zza()));
            zzhnwVarZzb.zzc((zzhny) zzc.zzc(zzhmrVar.zzc().zzc()));
            return zzhnwVarZzb.zze();
        } catch (zzids e) {
            throw new GeneralSecurityException("Parsing HmacParameters failed: ", e);
        }
    }

    static /* synthetic */ zzhmq zzd(zzhnq zzhnqVar, zzhdi zzhdiVar) {
        zzhrj zzhrjVarZze = zzhrk.zze();
        zzhrjVarZze.zza(zzf(zzhnqVar.zzf()));
        byte[] bArrZzc = zzhnqVar.zzd().zzc(zzhdiVar);
        zzhrjVarZze.zzb(zzibz.zzs(bArrZzc, 0, bArrZzc.length));
        return zzhmq.zza("type.googleapis.com/google.crypto.tink.HmacKey", ((zzhrk) zzhrjVarZze.zzbu()).zzaM(), zzhrq.SYMMETRIC, (zzhsn) zzc.zzb(zzhnqVar.zzf().zzf()), zzhnqVar.zzb());
    }

    static /* synthetic */ zzhnq zze(zzhmq zzhmqVar, zzhdi zzhdiVar) throws GeneralSecurityException {
        if (!zzhmqVar.zzg().equals("type.googleapis.com/google.crypto.tink.HmacKey")) {
            throw new IllegalArgumentException("Wrong type URL in call to HmacProtoSerialization.parseKey");
        }
        try {
            zzhrk zzhrkVarZzd = zzhrk.zzd(zzhmqVar.zzb(), zzicn.zza());
            if (zzhrkVarZzd.zza() != 0) {
                throw new GeneralSecurityException("Only version 0 keys are accepted");
            }
            zzhnw zzhnwVarZzb = zzhnz.zzb();
            zzhnwVarZzb.zza(zzhrkVarZzd.zzc().zzb());
            zzhnwVarZzb.zzb(zzhrkVarZzd.zzb().zzb());
            zzhnwVarZzb.zzd((zzhnx) zzd.zzc(zzhrkVarZzd.zzb().zza()));
            zzhnwVarZzb.zzc((zzhny) zzc.zzc(zzhmqVar.zzd()));
            zzhnz zzhnzVarZze = zzhnwVarZzb.zze();
            zzhnp zzhnpVarZzc = zzhnq.zzc();
            zzhnpVarZzc.zza(zzhnzVarZze);
            zzhnpVarZzc.zzb(zziaa.zza(zzhrkVarZzd.zzc().zzz(), zzhdiVar));
            zzhnpVarZzc.zzc(zzhmqVar.zze());
            return zzhnpVarZzc.zzd();
        } catch (zzids | IllegalArgumentException unused) {
            throw new GeneralSecurityException("Parsing HmacKey failed");
        }
    }

    private static zzhro zzf(zzhnz zzhnzVar) throws GeneralSecurityException {
        zzhrn zzhrnVarZzc = zzhro.zzc();
        zzhrnVarZzc.zzb(zzhnzVar.zzd());
        zzhrnVarZzc.zza((zzhri) zzd.zzb(zzhnzVar.zzg()));
        return (zzhro) zzhrnVarZzc.zzbu();
    }
}
