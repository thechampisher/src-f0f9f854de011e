package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final /* synthetic */ class zzheo implements zzhkq {
    static final /* synthetic */ zzheo zza = new zzheo();

    private /* synthetic */ zzheo() {
    }

    @Override // com.google.android.gms.internal.ads.zzhkq
    public final /* synthetic */ zzhco zza(zzhde zzhdeVar, Integer num) throws GeneralSecurityException {
        zzhes zzhesVar = (zzhes) zzhdeVar;
        int i = zzhep.zza;
        if (zzhesVar.zzc() == 24) {
            throw new GeneralSecurityException("192 bit AES EAX Parameters are not valid");
        }
        zzhel zzhelVar = new zzhel(null);
        zzhelVar.zza(zzhesVar);
        zzhelVar.zzc(num);
        zzhelVar.zzb(zziaa.zzb(zzhesVar.zzc()));
        return zzhelVar.zzd();
    }
}
