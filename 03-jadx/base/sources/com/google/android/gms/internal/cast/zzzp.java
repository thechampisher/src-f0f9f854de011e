package com.google.android.gms.internal.cast;

import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ConcurrentMap;

/* JADX INFO: compiled from: com.google.android.gms:play-services-cast@@22.3.1 */
/* JADX INFO: loaded from: classes7.dex */
final class zzzp {
    private static final zzzp zza = new zzzp();
    private final ConcurrentMap zzc = new ConcurrentHashMap();
    private final zzzt zzb = new zzza();

    private zzzp() {
    }

    static zzzp zza() {
        return zza;
    }

    final zzzs zzb(Class cls) {
        byte[] bArr = zzym.zzb;
        if (cls == null) {
            throw new NullPointerException("messageType");
        }
        ConcurrentMap concurrentMap = this.zzc;
        zzzs zzzsVarZza = (zzzs) concurrentMap.get(cls);
        if (zzzsVarZza == null) {
            zzzsVarZza = this.zzb.zza(cls);
            zzzs zzzsVar = (zzzs) concurrentMap.putIfAbsent(cls, zzzsVarZza);
            if (zzzsVar != null) {
                return zzzsVar;
            }
        }
        return zzzsVarZza;
    }
}
