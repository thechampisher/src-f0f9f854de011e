package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final /* synthetic */ class zzhew implements zzhkq {
    static final /* synthetic */ zzhew zza = new zzhew();

    private /* synthetic */ zzhew() {
    }

    @Override // com.google.android.gms.internal.ads.zzhkq
    public final /* synthetic */ zzhco zza(zzhde zzhdeVar, Integer num) throws GeneralSecurityException {
        zzhfb zzhfbVar = (zzhfb) zzhdeVar;
        int i = zzhey.zza;
        if (zzhfbVar.zzc() == 24) {
            throw new GeneralSecurityException("192 bit AES GCM Parameters are not valid");
        }
        zzhet zzhetVar = new zzhet(null);
        zzhetVar.zza(zzhfbVar);
        zzhetVar.zzc(num);
        zzhetVar.zzb(zziaa.zzb(zzhfbVar.zzc()));
        return zzhetVar.zzd();
    }
}
