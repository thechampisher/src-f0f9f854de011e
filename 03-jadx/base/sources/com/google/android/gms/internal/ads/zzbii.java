package com.google.android.gms.internal.ads;

import java.util.HashMap;
import java.util.Map;
import javax.annotation.ParametersAreNonnullByDefault;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
@ParametersAreNonnullByDefault
@Deprecated
public final class zzbii {
    private final Map zza = new HashMap();
    private final zzbik zzb;

    public zzbii(zzbik zzbikVar) {
        this.zzb = zzbikVar;
    }

    public final void zza(String str, zzbih zzbihVar) {
        this.zza.put(str, zzbihVar);
    }

    public final void zzb(String str, String str2, long j) {
        Map map = this.zza;
        zzbih zzbihVar = (zzbih) map.get(str2);
        String[] strArr = {str};
        if (zzbihVar != null) {
            this.zzb.zzb(zzbihVar, j, strArr);
        }
        map.put(str, new zzbih(j, null, null));
    }

    public final zzbik zzc() {
        return this.zzb;
    }
}
