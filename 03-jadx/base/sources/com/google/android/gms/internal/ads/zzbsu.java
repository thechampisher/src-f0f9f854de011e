package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzbsu implements zzcff {
    final /* synthetic */ zzbst zza;

    zzbsu(zzbsy zzbsyVar, zzbst zzbstVar) {
        this.zza = zzbstVar;
        Objects.requireNonNull(zzbsyVar);
    }

    @Override // com.google.android.gms.internal.ads.zzcff
    public final /* bridge */ /* synthetic */ void zza(Object obj) {
        com.google.android.gms.ads.internal.util.zze.zza("Getting a new session for JS Engine.");
        this.zza.zzf(((zzbru) obj).zzl());
    }
}
