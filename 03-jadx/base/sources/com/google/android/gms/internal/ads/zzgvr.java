package com.google.android.gms.internal.ads;

import java.util.Iterator;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgvr extends zzgya {
    final Iterator zza;
    Iterator zzb;
    final /* synthetic */ zzgvu zzc;

    zzgvr(zzgvu zzgvuVar) {
        Objects.requireNonNull(zzgvuVar);
        this.zzc = zzgvuVar;
        this.zza = ((zzgvm) zzgvuVar.map.values()).listIterator(0);
        this.zzb = zzgwc.zza;
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        return this.zzb.hasNext() || this.zza.hasNext();
    }

    @Override // java.util.Iterator
    public final Object next() {
        if (!this.zzb.hasNext()) {
            this.zzb = ((zzgvi) this.zza.next()).iterator();
        }
        return this.zzb.next();
    }
}
