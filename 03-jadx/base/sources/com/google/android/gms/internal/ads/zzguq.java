package com.google.android.gms.internal.ads;

import java.util.AbstractSet;
import java.util.Iterator;
import java.util.Map;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzguq extends AbstractSet {
    final /* synthetic */ zzgut zza;

    /* synthetic */ zzguq(zzgut zzgutVar, byte[] bArr) {
        Objects.requireNonNull(zzgutVar);
        this.zza = zzgutVar;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final void clear() {
        this.zza.clear();
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final boolean contains(Object obj) {
        return this.zza.containsKey(obj);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.lang.Iterable, java.util.Set
    public final Iterator iterator() {
        zzgut zzgutVar = this.zza;
        Map mapZzc = zzgutVar.zzc();
        return mapZzc != null ? mapZzc.keySet().iterator() : new zzgul(zzgutVar);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final boolean remove(Object obj) {
        zzgut zzgutVar = this.zza;
        Map mapZzc = zzgutVar.zzc();
        if (mapZzc != null) {
            return mapZzc.keySet().remove(obj);
        }
        return zzgutVar.zzj(obj) != zzgut.zzd;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final int size() {
        return this.zza.size();
    }
}
