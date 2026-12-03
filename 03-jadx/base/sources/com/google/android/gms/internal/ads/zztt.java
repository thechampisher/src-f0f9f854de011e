package com.google.android.gms.internal.ads;

import androidx.media3.common.PlaybackException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zztt implements zztw {
    zztt() {
    }

    @Override // com.google.android.gms.internal.ads.zztw
    public final zztp zza(zztr zztrVar, zzv zzvVar) {
        if (zzvVar.zzs == null) {
            return null;
        }
        return new zztx(new zzto(new zzty(1), PlaybackException.ERROR_CODE_DRM_SCHEME_UNSUPPORTED));
    }

    @Override // com.google.android.gms.internal.ads.zztw
    public final int zzb(zzv zzvVar) {
        return zzvVar.zzs != null ? 1 : 0;
    }
}
