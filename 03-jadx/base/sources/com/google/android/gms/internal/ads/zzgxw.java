package com.google.android.gms.internal.ads;

import java.util.Collection;
import java.util.Iterator;
import java.util.Set;
import java.util.SortedSet;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzgxw {
    public static zzgxv zza(Set set, Set set2) {
        zzgsj.zzk(set, "set1");
        zzgsj.zzk(set2, "set2");
        return new zzgxr(set, set2);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static Set zzb(Set set, zzgsk zzgskVar) {
        if (!(set instanceof SortedSet)) {
            if (!(set instanceof zzgxs)) {
                set.getClass();
                return new zzgxs(set, zzgskVar);
            }
            zzgxs zzgxsVar = (zzgxs) set;
            return new zzgxs((Set) zzgxsVar.zza, zzgsn.zzb(zzgxsVar.zzb, zzgskVar));
        }
        SortedSet sortedSet = (SortedSet) set;
        if (!(sortedSet instanceof zzgxs)) {
            sortedSet.getClass();
            return new zzgxt(sortedSet, zzgskVar);
        }
        zzgxs zzgxsVar2 = (zzgxs) sortedSet;
        return new zzgxt((SortedSet) zzgxsVar2.zza, zzgsn.zzb(zzgxsVar2.zzb, zzgskVar));
    }

    static int zzc(Set set) {
        Iterator it = set.iterator();
        int iHashCode = 0;
        while (it.hasNext()) {
            Object next = it.next();
            iHashCode += next != null ? next.hashCode() : 0;
        }
        return iHashCode;
    }

    static boolean zzd(Set set, Object obj) {
        if (set == obj) {
            return true;
        }
        if (obj instanceof Set) {
            Set set2 = (Set) obj;
            try {
                if (set.size() == set2.size() && set.containsAll(set2)) {
                    return true;
                }
            } catch (ClassCastException | NullPointerException unused) {
            }
        }
        return false;
    }

    static boolean zze(Set set, Iterator it) {
        boolean zRemove = false;
        while (it.hasNext()) {
            zRemove |= set.remove(it.next());
        }
        return zRemove;
    }

    static boolean zzf(Set set, Collection collection) {
        collection.getClass();
        if (collection instanceof zzgxd) {
            collection = ((zzgxd) collection).zza();
        }
        if (!(collection instanceof Set) || collection.size() <= set.size()) {
            return zze(set, collection.iterator());
        }
        Iterator it = set.iterator();
        boolean z = false;
        while (it.hasNext()) {
            if (collection.contains(it.next())) {
                it.remove();
                z = true;
            }
        }
        return z;
    }
}
