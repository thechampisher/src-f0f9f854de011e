package com.google.android.gms.internal.ads;

import androidx.exifinterface.media.ExifInterface;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzfwt implements zzfww {
    private static final zzaxw zza;

    static {
        zzaww zzawwVarZzj = zzaxw.zzj();
        zzawwVarZzj.zzo(ExifInterface.LONGITUDE_EAST);
        zza = (zzaxw) zzawwVarZzj.zzbu();
    }

    zzfwt() {
    }

    @Override // com.google.android.gms.internal.ads.zzfww
    public final zzaxw zza() {
        return zza;
    }
}
