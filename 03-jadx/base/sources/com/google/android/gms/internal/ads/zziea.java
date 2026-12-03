package com.google.android.gms.internal.ads;

import java.util.List;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zziea {
    zziea() {
    }

    public static final List zza(Object obj, long j) {
        zzidp zzidpVar = (zzidp) zziga.zzn(obj, j);
        if (zzidpVar.zza()) {
            return zzidpVar;
        }
        int size = zzidpVar.size();
        zzidp zzidpVarZzh = zzidpVar.zzh(size == 0 ? 10 : size + size);
        zziga.zzo(obj, j, zzidpVarZzh);
        return zzidpVarZzh;
    }
}
