package com.google.android.gms.internal.ads;

import com.google.firebase.analytics.FirebaseAnalytics;
import java.util.AbstractMap;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgxi extends zzgvm {
    final /* synthetic */ zzgxj zza;

    zzgxi(zzgxj zzgxjVar) {
        Objects.requireNonNull(zzgxjVar);
        this.zza = zzgxjVar;
    }

    @Override // java.util.List
    public final /* bridge */ /* synthetic */ Object get(int i) {
        zzgxj zzgxjVar = this.zza;
        zzgsj.zzm(i, zzgxjVar.zzw(), FirebaseAnalytics.Param.INDEX);
        int i2 = i + i;
        return new AbstractMap.SimpleImmutableEntry(Objects.requireNonNull(zzgxjVar.zzv()[i2]), Objects.requireNonNull(zzgxjVar.zzv()[i2 + 1]));
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final int size() {
        return this.zza.zzw();
    }

    @Override // com.google.android.gms.internal.ads.zzgvi
    public final boolean zzf() {
        return true;
    }
}
