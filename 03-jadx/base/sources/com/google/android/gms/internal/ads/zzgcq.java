package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgcq implements zzimd {
    final /* synthetic */ zzgcr zza;

    zzgcq(zzgcr zzgcrVar) {
        Objects.requireNonNull(zzgcrVar);
        this.zza = zzgcrVar;
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        zzgcr zzgcrVar = this.zza;
        return new zzgcu(zzgcrVar.zzb(), zzgcrVar.zzc(), null);
    }
}
