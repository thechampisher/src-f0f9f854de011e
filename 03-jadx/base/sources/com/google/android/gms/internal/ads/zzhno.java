package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhno implements zzhmp {
    private static final zzhno zza = new zzhno();

    private zzhno() {
    }

    static void zzc() throws GeneralSecurityException {
        zzhls.zza().zzc(zza);
    }

    @Override // com.google.android.gms.internal.ads.zzhmp
    public final Class zza() {
        return zzhnm.class;
    }

    @Override // com.google.android.gms.internal.ads.zzhmp
    public final Class zzb() {
        return zzhnm.class;
    }

    @Override // com.google.android.gms.internal.ads.zzhmp
    public final /* bridge */ /* synthetic */ Object zze(zzhky zzhkyVar, zzhlg zzhlgVar, zzhmo zzhmoVar) throws GeneralSecurityException {
        zzhzy zzhzyVarZzd;
        zzhcz zzhczVar = (zzhcz) zzhkyVar;
        zzhcx zzhcxVarZzc = zzhczVar.zzc();
        zzhme zzhmeVar = new zzhme();
        for (int i = 0; i < zzhkyVar.zzd(); i++) {
            zzhcx zzhcxVarZze = zzhczVar.zze(i);
            if (zzhcxVarZze.zzb().equals(zzhcq.zza)) {
                zzhnm zzhnmVar = (zzhnm) zzhmoVar.zza(zzhcxVarZze);
                zzhco zzhcoVarZza = zzhcxVarZze.zza();
                if (zzhcoVarZza instanceof zzhob) {
                    zzhzyVarZzd = ((zzhob) zzhcoVarZza).zze();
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
                zzhmeVar.zza(zzhzyVarZzd, zzhnmVar);
            }
        }
        return new zzhnn(zzhmeVar.zzb(), (zzhnm) zzhmoVar.zza(zzhcxVarZzc), null);
    }
}
