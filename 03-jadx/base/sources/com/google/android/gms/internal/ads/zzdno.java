package com.google.android.gms.internal.ads;

import android.text.TextUtils;
import java.lang.ref.WeakReference;
import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzdno implements zzbov {
    private final WeakReference zza;

    @Override // com.google.android.gms.internal.ads.zzbov
    public final void zza(Object obj, Map map) {
        zzdns zzdnsVar = (zzdns) this.zza.get();
        if (zzdnsVar != null && "_ac".equals((String) map.get("eventName"))) {
            zzdnsVar.zzD().onAdClicked();
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzmf)).booleanValue()) {
                zzdnsVar.zzE().zzdu();
                if (TextUtils.isEmpty((CharSequence) map.get("sccg"))) {
                    return;
                }
                zzdnsVar.zzE().zzdR();
            }
        }
    }
}
