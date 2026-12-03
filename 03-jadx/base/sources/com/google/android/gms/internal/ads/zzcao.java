package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzcao {
    public final long zza;
    public final zzcam zzb;

    public zzcao(zzcap zzcapVar, zzcam zzcamVar) {
        Objects.requireNonNull(zzcapVar);
        this.zza = com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis();
        this.zzb = zzcamVar;
    }
}
