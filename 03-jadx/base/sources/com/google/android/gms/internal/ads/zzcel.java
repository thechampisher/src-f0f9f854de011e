package com.google.android.gms.internal.ads;

import androidx.media3.exoplayer.rtsp.SessionDescription;
import java.math.BigInteger;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcel {
    private BigInteger zza = BigInteger.ONE;
    private String zzb = SessionDescription.SUPPORTED_SDP_VERSION;

    public final synchronized String zza() {
        String string;
        string = this.zza.toString();
        this.zza = this.zza.add(BigInteger.ONE);
        this.zzb = string;
        return string;
    }

    public final synchronized String zzb() {
        return this.zzb;
    }
}
