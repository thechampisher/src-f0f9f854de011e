package com.google.android.gms.internal.ads;

import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ConcurrentMap;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zziey {
    private static final zziey zza = new zziey();
    private final ConcurrentMap zzc = new ConcurrentHashMap();
    private final zzifh zzb = new zzief();

    private zziey() {
    }

    static zziey zza() {
        return zza;
    }

    final zzifg zzb(Class cls) {
        zzidq.zza(cls, "messageType");
        ConcurrentMap concurrentMap = this.zzc;
        zzifg zzifgVarZza = (zzifg) concurrentMap.get(cls);
        if (zzifgVarZza == null) {
            zzifgVarZza = this.zzb.zza(cls);
            zzifg zzifgVar = (zzifg) concurrentMap.putIfAbsent(cls, zzifgVarZza);
            if (zzifgVar != null) {
                return zzifgVar;
            }
        }
        return zzifgVarZza;
    }
}
