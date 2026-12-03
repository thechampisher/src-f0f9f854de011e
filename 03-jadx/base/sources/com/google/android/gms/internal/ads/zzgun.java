package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgun extends zzgup {
    final /* synthetic */ zzgut zza;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    zzgun(zzgut zzgutVar) {
        super(zzgutVar, null);
        Objects.requireNonNull(zzgutVar);
        this.zza = zzgutVar;
    }

    @Override // com.google.android.gms.internal.ads.zzgup
    final Object zza(int i) {
        return this.zza.zzp(i);
    }
}
