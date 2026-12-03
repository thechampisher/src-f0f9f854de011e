package com.google.android.gms.internal.ads;

import android.text.TextUtils;
import java.util.Map;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzckw implements zzbov {
    final /* synthetic */ zzclc zza;

    zzckw(zzclc zzclcVar) {
        Objects.requireNonNull(zzclcVar);
        this.zza = zzclcVar;
    }

    @Override // com.google.android.gms.internal.ads.zzbov
    public final /* bridge */ /* synthetic */ void zza(Object obj, Map map) {
        if (map != null) {
            String str = (String) map.get("height");
            if (TextUtils.isEmpty(str)) {
                return;
            }
            try {
                int i = Integer.parseInt(str);
                zzclc zzclcVar = this.zza;
                synchronized (zzclcVar) {
                    if (zzclcVar.zzaX() != i) {
                        zzclcVar.zzaY(i);
                        zzclcVar.requestLayout();
                    }
                }
            } catch (Exception e) {
                int i2 = com.google.android.gms.ads.internal.util.zze.zza;
                com.google.android.gms.ads.internal.util.client.zzo.zzj("Exception occurred while getting webview content height", e);
            }
        }
    }
}
