package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final /* synthetic */ class zzhed implements zzhkq {
    static final /* synthetic */ zzhed zza = new zzhed();

    private /* synthetic */ zzhed() {
    }

    @Override // com.google.android.gms.internal.ads.zzhkq
    public final /* synthetic */ zzhco zza(zzhde zzhdeVar, Integer num) throws GeneralSecurityException {
        zzhek zzhekVar = (zzhek) zzhdeVar;
        int i = zzheg.zza;
        if (zzhekVar.zzc() != 16 && zzhekVar.zzc() != 32) {
            throw new GeneralSecurityException("AES key size must be 16 or 32 bytes");
        }
        zzheb zzhebVar = new zzheb(null);
        zzhebVar.zza(zzhekVar);
        zzhebVar.zzd(num);
        zzhebVar.zzb(zziaa.zzb(zzhekVar.zzc()));
        zzhebVar.zzc(zziaa.zzb(zzhekVar.zzd()));
        return zzhebVar.zze();
    }
}
