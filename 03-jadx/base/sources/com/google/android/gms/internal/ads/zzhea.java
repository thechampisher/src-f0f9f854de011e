package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhea implements zzhmp {
    private static final zzhea zza = new zzhea();
    private static final zzhmj zzb = zzhmj.zzd(zzhdy.zza, zzhld.class, zzhch.class);

    zzhea() {
    }

    public static void zzc() throws GeneralSecurityException {
        zzhls.zza().zzc(zza);
        zzhls.zza().zzb(zzb);
    }

    public static void zzd(zzhmk zzhmkVar) throws GeneralSecurityException {
        zzhmkVar.zzb(zza);
    }

    @Override // com.google.android.gms.internal.ads.zzhmp
    public final Class zza() {
        return zzhch.class;
    }

    @Override // com.google.android.gms.internal.ads.zzhmp
    public final Class zzb() {
        return zzhch.class;
    }

    @Override // com.google.android.gms.internal.ads.zzhmp
    public final /* bridge */ /* synthetic */ Object zze(zzhky zzhkyVar, zzhlg zzhlgVar, zzhmo zzhmoVar) throws GeneralSecurityException {
        zzhlh zzhlhVar;
        zzhlh zzhlhVarZza;
        zzhzy zzhzyVarZzd;
        zzhme zzhmeVar = new zzhme();
        for (int i = 0; i < zzhkyVar.zzd(); i++) {
            zzhcx zzhcxVarZze = ((zzhcz) zzhkyVar).zze(i);
            if (zzhcxVarZze.zzb().equals(zzhcq.zza)) {
                zzhco zzhcoVarZza = zzhcxVarZze.zza();
                if (zzhcoVarZza instanceof zzhdv) {
                    zzhzyVarZzd = ((zzhdv) zzhcoVarZza).zzc();
                } else {
                    if (!(zzhcoVarZza instanceof zzhld)) {
                        String name = zzhcoVarZza.getClass().getName();
                        String strValueOf = String.valueOf(zzhcoVarZza.zza());
                        StringBuilder sb = new StringBuilder(String.valueOf(name).length() + 59 + String.valueOf(strValueOf).length());
                        sb.append("Cannot get output prefix for key of class ");
                        sb.append(name);
                        sb.append(" with parameters ");
                        sb.append(strValueOf);
                        throw new GeneralSecurityException(sb.toString());
                    }
                    zzhzyVarZzd = ((zzhld) zzhcoVarZza).zzd();
                }
                zzhmeVar.zza(zzhzyVarZzd, new zzhdx((zzhch) zzhmoVar.zza(zzhcxVarZze), zzhcxVarZze.zzc()));
            }
        }
        if (zzhlgVar.zza()) {
            zzhlhVar = zzhlk.zza;
            zzhlhVarZza = zzhlhVar;
        } else {
            zzhli zzhliVarZzb = zzhlq.zza().zzb();
            zzhlh zzhlhVarZza2 = zzhliVarZzb.zza(zzhkyVar, zzhlgVar, "aead", "encrypt");
            zzhlhVarZza = zzhliVarZzb.zza(zzhkyVar, zzhlgVar, "aead", "decrypt");
            zzhlhVar = zzhlhVarZza2;
        }
        zzhcz zzhczVar = (zzhcz) zzhkyVar;
        return new zzhdz(new zzhdx((zzhch) zzhmoVar.zza(zzhczVar.zzc()), zzhczVar.zzc().zzc()), zzhmeVar.zzb(), zzhlhVar, zzhlhVarZza, null);
    }
}
