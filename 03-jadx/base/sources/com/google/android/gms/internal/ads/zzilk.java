package com.google.android.gms.internal.ads;

import java.util.Iterator;
import java.util.List;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzilk implements Iterator {
    int zza = 0;
    final /* synthetic */ zzill zzb;

    zzilk(zzill zzillVar) {
        this.zzb = zzillVar;
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        int i = this.zza;
        zzill zzillVar = this.zzb;
        return i < zzillVar.zza.size() || zzillVar.zzb.hasNext();
    }

    @Override // java.util.Iterator
    public final Object next() {
        int i = this.zza;
        zzill zzillVar = this.zzb;
        List list = zzillVar.zza;
        if (i >= list.size()) {
            list.add(zzillVar.zzb.next());
            return next();
        }
        int i2 = this.zza;
        this.zza = i2 + 1;
        return list.get(i2);
    }

    @Override // java.util.Iterator
    public final void remove() {
        throw new UnsupportedOperationException();
    }
}
