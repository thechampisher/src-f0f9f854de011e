package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhxi implements zzhdg {
    private zzhxi(zzhdg zzhdgVar, byte[] bArr, byte[] bArr2) {
    }

    public static zzhdg zzb(zzhld zzhldVar) throws GeneralSecurityException {
        zzhmq zzhmqVarZzc = zzhldVar.zzc(zzhcm.zza());
        return new zzhxi((zzhdg) zzhkr.zza().zzc(zzhmqVarZzc.zzg(), zzhdg.class).zza(zzhmqVarZzc.zzb()), zzhxj.zzc(zzhmqVarZzc), zzhxj.zzd(zzhmqVarZzc));
    }

    @Override // com.google.android.gms.internal.ads.zzhdg
    public final byte[] zza(byte[] bArr) throws GeneralSecurityException {
        throw null;
    }
}
