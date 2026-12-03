package com.google.android.gms.internal.ads;

import java.util.ListIterator;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgwi extends zzgxz {
    final /* synthetic */ zzgwj zza;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    zzgwi(zzgwj zzgwjVar, ListIterator listIterator) {
        super(listIterator);
        Objects.requireNonNull(zzgwjVar);
        this.zza = zzgwjVar;
    }

    @Override // com.google.android.gms.internal.ads.zzgxy
    final Object zza(Object obj) {
        return this.zza.zzb.apply(obj);
    }
}
