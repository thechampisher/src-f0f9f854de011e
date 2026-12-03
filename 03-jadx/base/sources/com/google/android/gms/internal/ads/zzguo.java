package com.google.android.gms.internal.ads;

import java.util.AbstractSet;
import java.util.Iterator;
import java.util.Map;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzguo extends AbstractSet {
    final /* synthetic */ zzgut zza;

    /* synthetic */ zzguo(zzgut zzgutVar, byte[] bArr) {
        Objects.requireNonNull(zzgutVar);
        this.zza = zzgutVar;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final void clear() {
        this.zza.clear();
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final boolean contains(Object obj) {
        zzgut zzgutVar = this.zza;
        Map mapZzc = zzgutVar.zzc();
        if (mapZzc != null) {
            return mapZzc.entrySet().contains(obj);
        }
        if (obj instanceof Map.Entry) {
            Map.Entry entry = (Map.Entry) obj;
            int iZzi = zzgutVar.zzi(entry.getKey());
            if (iZzi != -1 && Objects.equals(zzgutVar.zzp(iZzi), entry.getValue())) {
                return true;
            }
        }
        return false;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.lang.Iterable, java.util.Set
    public final Iterator iterator() {
        zzgut zzgutVar = this.zza;
        Map mapZzc = zzgutVar.zzc();
        return mapZzc != null ? mapZzc.entrySet().iterator() : new zzgum(zzgutVar);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final boolean remove(Object obj) {
        int iZzh;
        int iZze;
        zzgut zzgutVar = this.zza;
        Map mapZzc = zzgutVar.zzc();
        if (mapZzc != null) {
            return mapZzc.entrySet().remove(obj);
        }
        if (!(obj instanceof Map.Entry)) {
            return false;
        }
        Map.Entry entry = (Map.Entry) obj;
        if (zzgutVar.zzb() || (iZze = zzguu.zze(entry.getKey(), entry.getValue(), (iZzh = zzgutVar.zzh()), zzgutVar.zzk(), zzgutVar.zzl(), zzgutVar.zzm(), zzgutVar.zzn())) == -1) {
            return false;
        }
        zzgutVar.zze(iZze, iZzh);
        zzgutVar.zzu(zzgutVar.zzt() - 1);
        zzgutVar.zzd();
        return true;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final int size() {
        return this.zza.size();
    }
}
