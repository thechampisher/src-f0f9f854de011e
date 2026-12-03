package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzxn extends zzafu {
    final /* synthetic */ zzxz zza;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    zzxn(zzxz zzxzVar, zzagj zzagjVar) {
        super(zzagjVar);
        Objects.requireNonNull(zzxzVar);
        this.zza = zzxzVar;
    }

    @Override // com.google.android.gms.internal.ads.zzafu, com.google.android.gms.internal.ads.zzagj
    public final long zza() {
        return this.zza.zzQ();
    }
}
