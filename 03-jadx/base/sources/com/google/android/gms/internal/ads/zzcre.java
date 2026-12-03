package com.google.android.gms.internal.ads;

import android.text.TextUtils;
import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcre implements zzcqy {
    private final zzebw zza;

    zzcre(zzebw zzebwVar) {
        this.zza = zzebwVar;
    }

    @Override // com.google.android.gms.internal.ads.zzcqy
    public final void zza(Map map) {
        String str = (String) map.get("gesture");
        if (TextUtils.isEmpty(str)) {
            return;
        }
        int iHashCode = str.hashCode();
        if (iHashCode != 97520651) {
            if (iHashCode == 109399814 && str.equals("shake")) {
                this.zza.zze(zzebs.SHAKE);
                return;
            }
        } else if (str.equals("flick")) {
            this.zza.zze(zzebs.FLICK);
            return;
        }
        this.zza.zze(zzebs.NONE);
    }
}
