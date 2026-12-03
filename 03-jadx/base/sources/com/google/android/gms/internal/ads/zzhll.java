package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final /* synthetic */ class zzhll implements zzhkq {
    static final /* synthetic */ zzhll zza = new zzhll();

    private /* synthetic */ zzhll() {
    }

    @Override // com.google.android.gms.internal.ads.zzhkq
    public final /* synthetic */ zzhco zza(zzhde zzhdeVar, Integer num) throws GeneralSecurityException {
        int i = zzhlm.zza;
        zzhru zzhruVarZzc = ((zzhle) zzhdeVar).zzb().zzc();
        zzhcp zzhcpVarZzd = zzhkr.zza().zzd(zzhruVarZzc.zza());
        if (!zzhkr.zza().zze(zzhruVarZzc.zza())) {
            throw new GeneralSecurityException("Creating new keys is not allowed.");
        }
        zzhrr zzhrrVarZzd = zzhcpVarZzd.zzd(zzhruVarZzc.zzb());
        return new zzhld(zzhmq.zza(zzhrrVarZzd.zza(), zzhrrVarZzd.zzb(), zzhrrVarZzd.zzc(), zzhruVarZzc.zzc(), num), zzhcm.zza());
    }
}
