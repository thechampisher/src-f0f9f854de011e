package com.google.android.gms.cast.internal;

import androidx.media3.exoplayer.rtsp.SessionDescription;
import com.google.android.gms.common.api.Api;
import java.nio.charset.Charset;
import java.nio.charset.StandardCharsets;

/* JADX INFO: compiled from: com.google.android.gms:play-services-cast@@22.3.1 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzal {
    public static final Api.ClientKey zza = new Api.ClientKey();
    public static final Api.ClientKey zzb = new Api.ClientKey();
    public static final Api.ClientKey zzc = new Api.ClientKey();
    public static final Api.ClientKey zzd = new Api.ClientKey();

    static {
        new Api.ClientKey();
        new Api.ClientKey();
        Charset charset = StandardCharsets.UTF_8;
        String.format("%s%s", "receiver-", SessionDescription.SUPPORTED_SDP_VERSION);
        int i = CastUtils.zza;
    }
}
