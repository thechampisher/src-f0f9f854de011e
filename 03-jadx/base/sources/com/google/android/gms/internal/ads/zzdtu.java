package com.google.android.gms.internal.ads;

import java.util.Map;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzdtu implements zzhas {
    final /* synthetic */ String zza = "sendMessageToNativeJs";
    final /* synthetic */ Map zzb;

    zzdtu(zzduc zzducVar, String str, Map map) {
        this.zzb = map;
        Objects.requireNonNull(zzducVar);
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final void zza(Throwable th) {
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final /* bridge */ /* synthetic */ void zzb(Object obj) {
        ((zzcjz) obj).zze(this.zza, this.zzb);
    }
}
