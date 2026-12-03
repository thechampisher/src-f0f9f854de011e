package com.google.android.gms.internal.ads;

import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcxa implements zzcxb {
    private final Map zza;

    zzcxa(Map map) {
        this.zza = map;
    }

    @Override // com.google.android.gms.internal.ads.zzcxb
    public final zzekx zza(int i, String str) {
        return (zzekx) this.zza.get(str);
    }
}
