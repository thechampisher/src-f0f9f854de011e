package com.google.android.gms.internal.ads;

import androidx.concurrent.futures.AbstractResolvableFuture$SafeAtomicHelper$$ExternalSyntheticBackportWithForwarding0;
import java.util.Set;
import java.util.concurrent.atomic.AtomicIntegerFieldUpdater;
import java.util.concurrent.atomic.AtomicReferenceFieldUpdater;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgzz extends zzgzy {
    private static final AtomicReferenceFieldUpdater zza = AtomicReferenceFieldUpdater.newUpdater(zzhab.class, Set.class, "seenExceptionsField");
    private static final AtomicIntegerFieldUpdater zzb = AtomicIntegerFieldUpdater.newUpdater(zzhab.class, "remainingField");

    private zzgzz() {
        throw null;
    }

    /* synthetic */ zzgzz(byte[] bArr) {
        super(null);
    }

    @Override // com.google.android.gms.internal.ads.zzgzy
    final void zza(zzhab zzhabVar, Set set, Set set2) {
        AbstractResolvableFuture$SafeAtomicHelper$$ExternalSyntheticBackportWithForwarding0.m(zza, zzhabVar, null, set2);
    }

    @Override // com.google.android.gms.internal.ads.zzgzy
    final int zzb(zzhab zzhabVar) {
        return zzb.decrementAndGet(zzhabVar);
    }
}
