package com.google.android.gms.internal.ads;

import java.util.Map;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzbrv implements zzbov {
    final /* synthetic */ zzbsc zza;
    private final zzbov zzb;

    public zzbrv(zzbsc zzbscVar, zzbov zzbovVar) {
        Objects.requireNonNull(zzbscVar);
        this.zza = zzbscVar;
        this.zzb = zzbovVar;
    }

    @Override // com.google.android.gms.internal.ads.zzbov
    public final /* bridge */ /* synthetic */ void zza(Object obj, Map map) {
        this.zzb.zza(this.zza, map);
    }

    final /* synthetic */ zzbov zzb() {
        return this.zzb;
    }
}
