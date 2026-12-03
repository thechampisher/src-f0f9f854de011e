package com.google.android.gms.internal.ads;

import java.util.ListIterator;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgwk extends zzgxz {
    final /* synthetic */ zzgwl zza;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    zzgwk(zzgwl zzgwlVar, ListIterator listIterator) {
        super(listIterator);
        Objects.requireNonNull(zzgwlVar);
        this.zza = zzgwlVar;
    }

    @Override // com.google.android.gms.internal.ads.zzgxy
    final Object zza(Object obj) {
        return this.zza.zzb.apply(obj);
    }
}
