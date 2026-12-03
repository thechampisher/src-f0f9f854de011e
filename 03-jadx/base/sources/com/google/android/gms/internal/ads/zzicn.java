package com.google.android.gms.internal.ads;

import java.util.Collections;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzicn {
    static final zzicn zza = new zzicn(true);
    public static final /* synthetic */ int zzb = 0;
    private static volatile boolean zzc = false;
    private static volatile zzicn zzd;
    private final Map zze;

    zzicn() {
        this.zze = new HashMap();
    }

    public static zzicn zza() {
        int i = zzibm.zza;
        return zza;
    }

    public static zzicn zzb() {
        zzicn zzicnVar = zzd;
        if (zzicnVar != null) {
            return zzicnVar;
        }
        synchronized (zzicn.class) {
            zzicn zzicnVar2 = zzd;
            if (zzicnVar2 != null) {
                return zzicnVar2;
            }
            int i = zzibm.zza;
            zzicn zzicnVarZzb = zzicv.zzb(zzicn.class);
            zzd = zzicnVarZzb;
            return zzicnVarZzb;
        }
    }

    public final zzidb zzc(zzieo zzieoVar, int i) {
        return (zzidb) this.zze.get(new zzicm(zzieoVar, i));
    }

    zzicn(boolean z) {
        this.zze = Collections.EMPTY_MAP;
    }
}
