package com.google.android.gms.internal.ads;

import java.util.Iterator;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgxk extends zzgvw {
    private final transient zzgvp zza;
    private final transient zzgvm zzb;

    zzgxk(zzgvp zzgvpVar, zzgvm zzgvmVar) {
        this.zza = zzgvpVar;
        this.zzb = zzgvmVar;
    }

    @Override // com.google.android.gms.internal.ads.zzgvi, java.util.AbstractCollection, java.util.Collection
    public final boolean contains(Object obj) {
        return this.zza.get(obj) != null;
    }

    @Override // com.google.android.gms.internal.ads.zzgvw, com.google.android.gms.internal.ads.zzgvi, java.util.AbstractCollection, java.util.Collection, java.lang.Iterable
    public final /* synthetic */ Iterator iterator() {
        return this.zzb.listIterator(0);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final int size() {
        return this.zza.size();
    }

    @Override // com.google.android.gms.internal.ads.zzgvw, com.google.android.gms.internal.ads.zzgvi
    /* JADX INFO: renamed from: zza */
    public final zzgya iterator() {
        return this.zzb.listIterator(0);
    }

    @Override // com.google.android.gms.internal.ads.zzgvw, com.google.android.gms.internal.ads.zzgvi
    public final zzgvm zze() {
        return this.zzb;
    }

    @Override // com.google.android.gms.internal.ads.zzgvi
    final boolean zzf() {
        return true;
    }

    @Override // com.google.android.gms.internal.ads.zzgvi
    final int zzg(Object[] objArr, int i) {
        return this.zzb.zzg(objArr, i);
    }
}
