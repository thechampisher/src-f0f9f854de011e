package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public class zzhla implements zzhcp {
    final String zza;
    final Class zzb;
    final zzhrq zzc;

    zzhla(String str, Class cls, zzhrq zzhrqVar, zziew zziewVar) {
        this.zza = str;
        this.zzb = cls;
        this.zzc = zzhrqVar;
    }

    public static zzhcp zze(String str, Class cls, zzhrq zzhrqVar, zziew zziewVar) {
        return new zzhla(str, cls, zzhrqVar, zziewVar);
    }

    public static zzhdf zzf(String str, Class cls, zziew zziewVar) {
        return new zzhkz(str, cls, zziewVar);
    }

    @Override // com.google.android.gms.internal.ads.zzhcp
    public final Object zza(zzibz zzibzVar) throws GeneralSecurityException {
        return zzhls.zza().zzd(zzhlv.zza().zzg(zzhmq.zza(this.zza, zzibzVar, this.zzc, zzhsn.RAW, null), zzhcm.zza()), this.zzb);
    }

    @Override // com.google.android.gms.internal.ads.zzhcp
    public final String zzb() {
        return this.zza;
    }

    @Override // com.google.android.gms.internal.ads.zzhcp
    public final Class zzc() {
        return this.zzb;
    }

    @Override // com.google.android.gms.internal.ads.zzhcp
    public final zzhrr zzd(zzibz zzibzVar) throws GeneralSecurityException {
        zzhrt zzhrtVarZze = zzhru.zze();
        zzhrtVarZze.zza(this.zza);
        zzhrtVarZze.zzb(zzibzVar);
        zzhrtVarZze.zzc(zzhsn.RAW);
        zzhmq zzhmqVar = (zzhmq) zzhlv.zza().zzh(zzhlm.zza().zzc(zzhlv.zza().zzj(zzhmr.zzb((zzhru) zzhrtVarZze.zzbu())), null), zzhmq.class, zzhcm.zza());
        zzhrp zzhrpVarZzd = zzhrr.zzd();
        zzhrpVarZzd.zza(zzhmqVar.zzg());
        zzhrpVarZzd.zzb(zzhmqVar.zzb());
        zzhrpVarZzd.zzc(zzhmqVar.zzc());
        return (zzhrr) zzhrpVarZzd.zzbu();
    }
}
