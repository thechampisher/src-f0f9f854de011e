package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final /* synthetic */ class zzhfv implements zzhmi {
    static final /* synthetic */ zzhfv zza = new zzhfv();

    private /* synthetic */ zzhfv() {
    }

    @Override // com.google.android.gms.internal.ads.zzhmi
    public final /* synthetic */ Object zza(zzhco zzhcoVar) throws GeneralSecurityException {
        zzhgg zzhggVar = (zzhgg) zzhcoVar;
        int i = zzhfx.zza;
        String strZzb = zzhggVar.zze().zzb();
        zzhdw zzhdwVarZzd = zzhggVar.zze().zzd();
        zzhch zzhchVarZzb = zzhdc.zza(strZzb).zzb();
        int i2 = zzhfu.zza;
        try {
            return zzhiy.zzc(new zzhfu(zzhru.zzd(zzhdk.zza(zzhdwVarZzd), zzicn.zza()), zzhchVarZzb), zzhggVar.zzc());
        } catch (zzids e) {
            throw new GeneralSecurityException(e);
        }
    }
}
