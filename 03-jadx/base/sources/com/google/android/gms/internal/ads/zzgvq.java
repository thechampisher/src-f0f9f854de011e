package com.google.android.gms.internal.ads;

import java.util.AbstractMap;
import java.util.Iterator;
import java.util.Map;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgvq extends zzgya {
    final Iterator zza;
    Object zzb;
    Iterator zzc;
    final /* synthetic */ zzgvu zzd;

    zzgvq(zzgvu zzgvuVar) {
        Objects.requireNonNull(zzgvuVar);
        this.zzd = zzgvuVar;
        this.zza = zzgvuVar.map.entrySet().zze().listIterator(0);
        this.zzb = null;
        this.zzc = zzgwc.zza;
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        return this.zzc.hasNext() || this.zza.hasNext();
    }

    @Override // java.util.Iterator
    public final /* bridge */ /* synthetic */ Object next() {
        if (!this.zzc.hasNext()) {
            Map.Entry entry = (Map.Entry) this.zza.next();
            this.zzb = entry.getKey();
            this.zzc = ((zzgvi) entry.getValue()).iterator();
        }
        return new AbstractMap.SimpleImmutableEntry(Objects.requireNonNull(this.zzb), this.zzc.next());
    }
}
