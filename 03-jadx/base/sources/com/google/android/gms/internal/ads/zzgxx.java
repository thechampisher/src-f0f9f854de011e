package com.google.android.gms.internal.ads;

import java.util.Iterator;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgxx extends zzgvw {
    final transient Object zza;

    zzgxx(Object obj) {
        obj.getClass();
        this.zza = obj;
    }

    @Override // com.google.android.gms.internal.ads.zzgvi, java.util.AbstractCollection, java.util.Collection
    public final boolean contains(Object obj) {
        return this.zza.equals(obj);
    }

    @Override // com.google.android.gms.internal.ads.zzgvw, java.util.Collection, java.util.Set
    public final int hashCode() {
        return this.zza.hashCode();
    }

    @Override // com.google.android.gms.internal.ads.zzgvw, com.google.android.gms.internal.ads.zzgvi, java.util.AbstractCollection, java.util.Collection, java.lang.Iterable
    public final /* synthetic */ Iterator iterator() {
        return new zzgwe(this.zza);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final int size() {
        return 1;
    }

    @Override // java.util.AbstractCollection
    public final String toString() {
        String string = this.zza.toString();
        StringBuilder sb = new StringBuilder(String.valueOf(string).length() + 2);
        sb.append("[");
        sb.append(string);
        sb.append("]");
        return sb.toString();
    }

    @Override // com.google.android.gms.internal.ads.zzgvw, com.google.android.gms.internal.ads.zzgvi
    /* JADX INFO: renamed from: zza */
    public final zzgya iterator() {
        return new zzgwe(this.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzgvw, com.google.android.gms.internal.ads.zzgvi
    public final zzgvm zze() {
        return zzgvm.zzj(this.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzgvi
    final boolean zzf() {
        return false;
    }

    @Override // com.google.android.gms.internal.ads.zzgvi
    final int zzg(Object[] objArr, int i) {
        objArr[i] = this.zza;
        return i + 1;
    }
}
