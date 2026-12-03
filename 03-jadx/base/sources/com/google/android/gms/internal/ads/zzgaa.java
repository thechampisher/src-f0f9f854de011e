package com.google.android.gms.internal.ads;

import java.util.Map;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzgaa {
    private final zzfzw zza;

    public final /* synthetic */ zzfzy zza() {
        zzidd zziddVarZzbu = this.zza.zzbu();
        Intrinsics.checkNotNullExpressionValue(zziddVarZzbu, "build(...)");
        return (zzfzy) zziddVarZzbu;
    }

    public final /* synthetic */ zzigj zzb() {
        Map mapZzb = this.zza.zzb();
        Intrinsics.checkNotNullExpressionValue(mapZzb, "getQueryIdToAdQualityDataMapMap(...)");
        return new zzigj(mapZzb);
    }

    public final void zzc(zzigj zzigjVar, String key, zzfzu value) {
        Intrinsics.checkNotNullParameter(zzigjVar, "<this>");
        Intrinsics.checkNotNullParameter(key, "key");
        Intrinsics.checkNotNullParameter(value, "value");
        this.zza.zzc(key, value);
    }

    public final /* synthetic */ void zzd(zzigj zzigjVar, String key) {
        Intrinsics.checkNotNullParameter(zzigjVar, "<this>");
        Intrinsics.checkNotNullParameter(key, "key");
        this.zza.zza(key);
    }
}
