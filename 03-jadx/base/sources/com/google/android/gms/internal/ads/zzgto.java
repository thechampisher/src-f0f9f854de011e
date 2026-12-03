package com.google.android.gms.internal.ads;

import java.util.Collection;
import java.util.Iterator;
import java.util.Map;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgto implements Iterator {
    final Iterator zza;
    Collection zzb;
    final /* synthetic */ zzgtp zzc;

    zzgto(zzgtp zzgtpVar) {
        Objects.requireNonNull(zzgtpVar);
        this.zzc = zzgtpVar;
        this.zza = zzgtpVar.zza.entrySet().iterator();
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        return this.zza.hasNext();
    }

    @Override // java.util.Iterator
    public final /* bridge */ /* synthetic */ Object next() {
        Map.Entry entry = (Map.Entry) this.zza.next();
        this.zzb = (Collection) entry.getValue();
        return this.zzc.zzb(entry);
    }

    @Override // java.util.Iterator
    public final void remove() {
        zzgsj.zzj(this.zzb != null, "no calls to next() since the last call to remove()");
        this.zza.remove();
        int size = this.zzb.size();
        zzguc zzgucVar = this.zzc.zzb;
        zzgucVar.zzq(zzgucVar.zzp() - size);
        this.zzb.clear();
        this.zzb = null;
    }
}
