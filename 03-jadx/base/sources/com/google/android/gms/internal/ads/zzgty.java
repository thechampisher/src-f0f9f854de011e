package com.google.android.gms.internal.ads;

import java.util.Collection;
import java.util.ConcurrentModificationException;
import java.util.Iterator;
import java.util.List;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
class zzgty implements Iterator {
    final Iterator zza;
    final Collection zzb;
    final /* synthetic */ zzgtz zzc;

    zzgty(zzgtz zzgtzVar) {
        Objects.requireNonNull(zzgtzVar);
        this.zzc = zzgtzVar;
        this.zzb = zzgtzVar.zzb;
        Collection collection = zzgtzVar.zzb;
        this.zza = collection instanceof List ? ((List) collection).listIterator() : collection.iterator();
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        zza();
        return this.zza.hasNext();
    }

    @Override // java.util.Iterator
    public final Object next() {
        zza();
        return this.zza.next();
    }

    @Override // java.util.Iterator
    public final void remove() {
        this.zza.remove();
        zzgtz zzgtzVar = this.zzc;
        zzguc zzgucVar = zzgtzVar.zze;
        zzgucVar.zzq(zzgucVar.zzp() - 1);
        zzgtzVar.zzb();
    }

    final void zza() {
        zzgtz zzgtzVar = this.zzc;
        zzgtzVar.zza();
        if (zzgtzVar.zzb != this.zzb) {
            throw new ConcurrentModificationException();
        }
    }

    zzgty(zzgtz zzgtzVar, Iterator it) {
        Objects.requireNonNull(zzgtzVar);
        this.zzc = zzgtzVar;
        this.zzb = zzgtzVar.zzb;
        this.zza = it;
    }
}
