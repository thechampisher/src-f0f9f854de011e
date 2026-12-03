package com.google.android.gms.internal.ads;

import java.util.Iterator;
import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgxj extends zzgvw {
    private final transient zzgvp zza;
    private final transient Object[] zzb;
    private final transient int zzc;

    zzgxj(zzgvp zzgvpVar, Object[] objArr, int i, int i2) {
        this.zza = zzgvpVar;
        this.zzb = objArr;
        this.zzc = i2;
    }

    @Override // com.google.android.gms.internal.ads.zzgvi, java.util.AbstractCollection, java.util.Collection
    public final boolean contains(Object obj) {
        if (obj instanceof Map.Entry) {
            Map.Entry entry = (Map.Entry) obj;
            Object key = entry.getKey();
            Object value = entry.getValue();
            if (value != null && value.equals(this.zza.get(key))) {
                return true;
            }
        }
        return false;
    }

    @Override // com.google.android.gms.internal.ads.zzgvw, com.google.android.gms.internal.ads.zzgvi, java.util.AbstractCollection, java.util.Collection, java.lang.Iterable
    public final /* synthetic */ Iterator iterator() {
        return zze().listIterator(0);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final int size() {
        return this.zzc;
    }

    @Override // com.google.android.gms.internal.ads.zzgvw, com.google.android.gms.internal.ads.zzgvi
    /* JADX INFO: renamed from: zza */
    public final zzgya iterator() {
        return zze().listIterator(0);
    }

    @Override // com.google.android.gms.internal.ads.zzgvi
    final boolean zzf() {
        return true;
    }

    @Override // com.google.android.gms.internal.ads.zzgvi
    final int zzg(Object[] objArr, int i) {
        return zze().zzg(objArr, i);
    }

    @Override // com.google.android.gms.internal.ads.zzgvw
    final zzgvm zzr() {
        return new zzgxi(this);
    }

    final /* synthetic */ Object[] zzv() {
        return this.zzb;
    }

    final /* synthetic */ int zzw() {
        return this.zzc;
    }
}
