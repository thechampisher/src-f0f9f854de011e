package com.google.android.gms.internal.ads;

import java.io.IOException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzieh {
    private final zzieg zza;

    private zzieh(zzigg zziggVar, Object obj, zzigg zziggVar2, Object obj2) {
        this.zza = new zzieg(zziggVar, "", zziggVar2, obj2);
    }

    public static zzieh zza(zzigg zziggVar, Object obj, zzigg zziggVar2, Object obj2) {
        return new zzieh(zziggVar, "", zziggVar2, obj2);
    }

    static void zzb(zzici zziciVar, zzieg zziegVar, Object obj, Object obj2) throws IOException {
        zzics.zzf(zziciVar, zziegVar.zza, 1, obj);
        zzics.zzf(zziciVar, zziegVar.zzc, 2, obj2);
    }

    static int zzc(zzieg zziegVar, Object obj, Object obj2) {
        return zzics.zzh(zziegVar.zza, 1, obj) + zzics.zzh(zziegVar.zzc, 2, obj2);
    }

    public final int zzd(int i, Object obj, Object obj2) {
        zzieg zziegVar = this.zza;
        int iZzF = zzici.zzF(i << 3);
        int iZzc = zzc(zziegVar, obj, obj2);
        return iZzF + zzici.zzF(iZzc) + iZzc;
    }

    final zzieg zze() {
        return this.zza;
    }
}
