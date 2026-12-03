package com.google.android.gms.internal.ads;

import android.os.Build;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final /* synthetic */ class zzvk implements zzvn {
    static final /* synthetic */ zzvk zza = new zzvk();

    private /* synthetic */ zzvk() {
    }

    @Override // com.google.android.gms.internal.ads.zzvn
    public final /* synthetic */ int zza(Object obj) {
        int i = zzvo.zza;
        String str = ((zzuv) obj).zza;
        if (str.startsWith("OMX.google") || str.startsWith("c2.android")) {
            return 1;
        }
        return (Build.VERSION.SDK_INT >= 26 || !str.equals("OMX.MTK.AUDIO.DECODER.RAW")) ? 0 : -1;
    }
}
