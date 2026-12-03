package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhvn implements zzhmp {
    private static final zzhvn zza = new zzhvn();
    private static final zzhmj zzb = zzhmj.zzd(zzhvk.zza, zzhld.class, zzhdh.class);

    static void zzc() throws GeneralSecurityException {
        zzhls.zza().zzc(zza);
        zzhls.zza().zzb(zzb);
    }

    @Override // com.google.android.gms.internal.ads.zzhmp
    public final Class zza() {
        return zzhdh.class;
    }

    @Override // com.google.android.gms.internal.ads.zzhmp
    public final Class zzb() {
        return zzhdh.class;
    }

    @Override // com.google.android.gms.internal.ads.zzhmp
    public final /* bridge */ /* synthetic */ Object zze(zzhky zzhkyVar, zzhlg zzhlgVar, zzhmo zzhmoVar) throws GeneralSecurityException {
        zzhzy zzhzyVarZzd;
        zzhme zzhmeVar = new zzhme();
        for (int i = 0; i < zzhkyVar.zzd(); i++) {
            zzhcx zzhcxVarZze = ((zzhcz) zzhkyVar).zze(i);
            if (zzhcxVarZze.zzb().equals(zzhcq.zza)) {
                zzhdh zzhdhVar = (zzhdh) zzhmoVar.zza(zzhcxVarZze);
                zzhco zzhcoVarZza = zzhcxVarZze.zza();
                if (zzhcoVarZza instanceof zzhwp) {
                    zzhzyVarZzd = ((zzhwp) zzhcoVarZza).zze();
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
                zzhmeVar.zza(zzhzyVarZzd, new zzhvl(zzhdhVar, zzhcxVarZze.zzc()));
            }
        }
        return new zzhvm(zzhmeVar.zzb(), !zzhlgVar.zza() ? zzhlq.zza().zzb().zza(zzhkyVar, zzhlgVar, "public_key_verify", "verify") : zzhlk.zza);
    }
}
