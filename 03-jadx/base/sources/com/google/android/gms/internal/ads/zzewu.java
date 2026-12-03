package com.google.android.gms.internal.ads;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzewu implements zzilu {
    public static zzewu zza() {
        return zzewt.zza;
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* synthetic */ Object zzb() {
        List arrayList = new ArrayList();
        zzbhm zzbhmVar = zzbhv.zznh;
        if (!((String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhmVar)).isEmpty()) {
            arrayList = Arrays.asList(((String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhmVar)).split(","));
        }
        zzimc.zzb(arrayList);
        return arrayList;
    }
}
