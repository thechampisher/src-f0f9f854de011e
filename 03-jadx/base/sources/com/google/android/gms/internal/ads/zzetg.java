package com.google.android.gms.internal.ads;

import android.os.Bundle;
import androidx.media3.exoplayer.rtsp.SessionDescription;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzetg implements zzfbn {
    private final boolean zza;

    public zzetg(boolean z) {
        this.zza = z;
    }

    @Override // com.google.android.gms.internal.ads.zzfbn
    public final /* bridge */ /* synthetic */ void zza(Object obj) {
        ((Bundle) obj).putString("adid_p", true != this.zza ? SessionDescription.SUPPORTED_SDP_VERSION : "1");
    }
}
