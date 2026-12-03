package com.google.android.gms.internal.ads;

import java.io.Serializable;
import java.util.Collection;
import java.util.Map;
import java.util.Set;
import java.util.SortedMap;
import kotlinx.serialization.json.internal.AbstractJsonLexerKt;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public abstract class zzgvp<K, V> implements Map<K, V>, Serializable {
    private transient zzgvw zza;
    private transient zzgvw zzb;
    private transient zzgvi zzc;

    zzgvp() {
    }

    public static zzgvp zza() {
        return zzgxm.zza;
    }

    public static zzgvp zzb(Object obj, Object obj2) {
        zzgui.zza("dialog_not_shown_reason", obj2);
        return zzgxm.zzk(1, new Object[]{"dialog_not_shown_reason", obj2}, null);
    }

    public static zzgvp zzc(Map map) {
        if ((map instanceof zzgvp) && !(map instanceof SortedMap)) {
            zzgvp zzgvpVar = (zzgvp) map;
            zzgvpVar.zzj();
            return zzgvpVar;
        }
        Set<Map.Entry<K, V>> setEntrySet = map.entrySet();
        zzgvo zzgvoVar = new zzgvo(setEntrySet instanceof Collection ? setEntrySet.size() : 4);
        zzgvoVar.zzb(setEntrySet);
        return zzgvoVar.zzc();
    }

    @Override // java.util.Map
    @Deprecated
    public final void clear() {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.Map
    public final boolean containsKey(Object obj) {
        return get(obj) != null;
    }

    @Override // java.util.Map
    public final boolean containsValue(Object obj) {
        return values().contains(obj);
    }

    @Override // java.util.Map
    public final boolean equals(Object obj) {
        return zzgwt.zzb(this, obj);
    }

    @Override // java.util.Map
    public abstract Object get(Object obj);

    @Override // java.util.Map
    public final Object getOrDefault(Object obj, Object obj2) {
        Object obj3 = get(obj);
        return obj3 != null ? obj3 : obj2;
    }

    @Override // java.util.Map
    public final int hashCode() {
        return zzgxw.zzc(entrySet());
    }

    @Override // java.util.Map
    public final boolean isEmpty() {
        return size() == 0;
    }

    @Override // java.util.Map
    @Deprecated
    public final Object put(Object obj, Object obj2) {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.Map
    @Deprecated
    public final void putAll(Map map) {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.Map
    @Deprecated
    public final Object remove(Object obj) {
        throw new UnsupportedOperationException();
    }

    public final String toString() {
        int size = size();
        zzgui.zzb(size, "size");
        StringBuilder sb = new StringBuilder((int) Math.min(((long) size) * 8, 1073741824L));
        sb.append(AbstractJsonLexerKt.BEGIN_OBJ);
        boolean z = true;
        for (Map.Entry<K, V> entry : entrySet()) {
            if (!z) {
                sb.append(", ");
            }
            sb.append(entry.getKey());
            sb.append('=');
            sb.append(entry.getValue());
            z = false;
        }
        sb.append(AbstractJsonLexerKt.END_OBJ);
        return sb.toString();
    }

    @Override // java.util.Map
    /* JADX INFO: renamed from: zzd, reason: merged with bridge method [inline-methods] */
    public final zzgvw entrySet() {
        zzgvw zzgvwVar = this.zza;
        if (zzgvwVar != null) {
            return zzgvwVar;
        }
        zzgvw zzgvwVarZze = zze();
        this.zza = zzgvwVarZze;
        return zzgvwVarZze;
    }

    abstract zzgvw zze();

    @Override // java.util.Map
    /* JADX INFO: renamed from: zzf, reason: merged with bridge method [inline-methods] */
    public final zzgvw keySet() {
        zzgvw zzgvwVar = this.zzb;
        if (zzgvwVar != null) {
            return zzgvwVar;
        }
        zzgvw zzgvwVarZzg = zzg();
        this.zzb = zzgvwVarZzg;
        return zzgvwVarZzg;
    }

    abstract zzgvw zzg();

    @Override // java.util.Map
    /* JADX INFO: renamed from: zzh, reason: merged with bridge method [inline-methods] */
    public final zzgvi values() {
        zzgvi zzgviVar = this.zzc;
        if (zzgviVar != null) {
            return zzgviVar;
        }
        zzgvi zzgviVarZzi = zzi();
        this.zzc = zzgviVarZzi;
        return zzgviVarZzi;
    }

    abstract zzgvi zzi();

    abstract boolean zzj();
}
