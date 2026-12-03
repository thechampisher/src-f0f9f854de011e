package com.google.android.gms.internal.ads;

import java.util.Collections;
import java.util.Set;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdhz implements zzilu {
    private final zzdhw zza;

    private zzdhz(zzdhw zzdhwVar) {
        this.zza = zzdhwVar;
    }

    public static zzdhz zza(zzdhw zzdhwVar) {
        return new zzdhz(zzdhwVar);
    }

    public static Set zzc(zzdhw zzdhwVar) {
        Set set = Collections.EMPTY_SET;
        zzimc.zzb(set);
        return set;
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* synthetic */ Object zzb() {
        return zzc(this.zza);
    }
}
