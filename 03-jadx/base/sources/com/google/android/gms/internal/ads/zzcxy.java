package com.google.android.gms.internal.ads;

import java.util.Objects;
import org.checkerframework.checker.nullness.compatqual.NullableDecl;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzcxy implements zzhas {
    final /* synthetic */ zzcyc zza;

    zzcxy(zzcyc zzcycVar) {
        Objects.requireNonNull(zzcycVar);
        this.zza = zzcycVar;
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final void zza(Throwable th) {
        this.zza.zzk().zzn(false);
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final /* bridge */ /* synthetic */ void zzb(@NullableDecl Object obj) {
        this.zza.zzk().zzn(true);
    }
}
