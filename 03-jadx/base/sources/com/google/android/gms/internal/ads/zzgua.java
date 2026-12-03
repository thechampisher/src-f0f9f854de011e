package com.google.android.gms.internal.ads;

import java.util.List;
import java.util.ListIterator;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgua extends zzgty implements ListIterator {
    final /* synthetic */ zzgub zzd;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    zzgua(zzgub zzgubVar) {
        super(zzgubVar);
        Objects.requireNonNull(zzgubVar);
        this.zzd = zzgubVar;
    }

    @Override // java.util.ListIterator
    public final void add(Object obj) {
        zzgub zzgubVar = this.zzd;
        boolean zIsEmpty = zzgubVar.isEmpty();
        zza();
        ((ListIterator) this.zza).add(obj);
        zzguc zzgucVar = zzgubVar.zzf;
        zzgucVar.zzq(zzgucVar.zzp() + 1);
        if (zIsEmpty) {
            zzgubVar.zzc();
        }
    }

    @Override // java.util.ListIterator
    public final boolean hasPrevious() {
        zza();
        return ((ListIterator) this.zza).hasPrevious();
    }

    @Override // java.util.ListIterator
    public final int nextIndex() {
        zza();
        return ((ListIterator) this.zza).nextIndex();
    }

    @Override // java.util.ListIterator
    public final Object previous() {
        zza();
        return ((ListIterator) this.zza).previous();
    }

    @Override // java.util.ListIterator
    public final int previousIndex() {
        zza();
        return ((ListIterator) this.zza).previousIndex();
    }

    @Override // java.util.ListIterator
    public final void set(Object obj) {
        zza();
        ((ListIterator) this.zza).set(obj);
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    zzgua(zzgub zzgubVar, int i) {
        super(zzgubVar, ((List) zzgubVar.zzb).listIterator(i));
        Objects.requireNonNull(zzgubVar);
        this.zzd = zzgubVar;
    }
}
