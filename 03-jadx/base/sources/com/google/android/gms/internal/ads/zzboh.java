package com.google.android.gms.internal.ads;

import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzboh implements zzbov {
    zzboh() {
    }

    @Override // com.google.android.gms.internal.ads.zzbov
    public final /* bridge */ /* synthetic */ void zza(Object obj, Map map) {
        zzcjz zzcjzVar = (zzcjz) obj;
        String str = (String) map.get("action");
        if ("pause".equals(str)) {
            zzcjzVar.zzdk();
        } else if ("resume".equals(str)) {
            zzcjzVar.zzdl();
        }
    }
}
