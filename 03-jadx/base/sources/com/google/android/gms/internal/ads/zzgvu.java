package com.google.android.gms.internal.ads;

import java.io.Serializable;
import java.util.Collection;
import java.util.Map;
import java.util.Set;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public class zzgvu<K, V> extends zzgug<K, V> implements Serializable {
    final transient zzgvp<K, ? extends zzgvi<V>> map;
    final transient int size;

    zzgvu(zzgvp zzgvpVar, int i) {
        this.map = zzgvpVar;
        this.size = i;
    }

    @Override // com.google.android.gms.internal.ads.zzgwu
    public final int zzd() {
        throw null;
    }

    @Override // com.google.android.gms.internal.ads.zzguf, com.google.android.gms.internal.ads.zzgwu
    @Deprecated
    public final boolean zze(Object obj, Object obj2) {
        throw null;
    }

    @Override // com.google.android.gms.internal.ads.zzgwu
    @Deprecated
    public final void zzf() {
        throw null;
    }

    @Override // com.google.android.gms.internal.ads.zzguf
    final Set zzh() {
        throw new AssertionError("unreachable");
    }

    @Override // com.google.android.gms.internal.ads.zzguf
    final /* synthetic */ Collection zzj() {
        return new zzgvt(this);
    }

    @Override // com.google.android.gms.internal.ads.zzguf
    final Map zzl() {
        throw new AssertionError("should never be called");
    }

    @Override // com.google.android.gms.internal.ads.zzguf
    public final boolean zzr(Object obj) {
        return obj != null && super.zzr(obj);
    }

    @Override // com.google.android.gms.internal.ads.zzguf, com.google.android.gms.internal.ads.zzgwu
    public final /* bridge */ /* synthetic */ Collection zzt() {
        throw null;
    }

    @Override // com.google.android.gms.internal.ads.zzguf, com.google.android.gms.internal.ads.zzgwu
    public /* synthetic */ Map zzu() {
        return this.map;
    }
}
