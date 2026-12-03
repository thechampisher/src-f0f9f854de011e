package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzfob implements zzhas {
    final /* synthetic */ zzfnw zza;
    final /* synthetic */ zzfog zzb;

    zzfob(zzfog zzfogVar, zzfnw zzfnwVar) {
        this.zza = zzfnwVar;
        Objects.requireNonNull(zzfogVar);
        this.zzb = zzfogVar;
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final void zza(Throwable th) {
        this.zzb.zza.zzg().zzc(this.zza, th);
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final void zzb(Object obj) {
        this.zzb.zza.zzg().zzd(this.zza);
    }
}
