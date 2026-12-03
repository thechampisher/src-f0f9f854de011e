package com.google.android.gms.internal.ads;

import java.util.Iterator;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgvt extends zzgvi {
    private final transient zzgvu zza;

    zzgvt(zzgvu zzgvuVar) {
        this.zza = zzgvuVar;
    }

    @Override // com.google.android.gms.internal.ads.zzgvi, java.util.AbstractCollection, java.util.Collection
    public final boolean contains(Object obj) {
        return this.zza.zzr(obj);
    }

    @Override // com.google.android.gms.internal.ads.zzgvi, java.util.AbstractCollection, java.util.Collection, java.lang.Iterable
    public final /* synthetic */ Iterator iterator() {
        return new zzgvr(this.zza);
    }

    @Override // java.util.AbstractCollection, java.util.Collection
    public final int size() {
        return this.zza.size;
    }

    @Override // com.google.android.gms.internal.ads.zzgvi
    /* JADX INFO: renamed from: zza */
    public final zzgya iterator() {
        return new zzgvr(this.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzgvi
    final boolean zzf() {
        throw null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.google.android.gms.internal.ads.zzgvi
    final int zzg(Object[] objArr, int i) {
        zzgyb zzgybVarListIterator = ((zzgvm) this.zza.map.values()).listIterator(0);
        while (zzgybVarListIterator.hasNext()) {
            i = ((zzgvi) zzgybVarListIterator.next()).zzg(objArr, i);
        }
        return i;
    }
}
