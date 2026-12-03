package com.google.android.gms.internal.ads;

import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzboj implements zzbov {
    zzboj() {
    }

    @Override // com.google.android.gms.internal.ads.zzbov
    public final /* bridge */ /* synthetic */ void zza(Object obj, Map map) {
        zzcjz zzcjzVar = (zzcjz) obj;
        if (map.containsKey("start")) {
            zzcjzVar.zzas(true);
        }
        if (map.containsKey("stop")) {
            zzcjzVar.zzas(false);
        }
    }
}
