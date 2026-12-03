package com.google.android.gms.internal.ads;

import java.util.NoSuchElementException;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzibr extends zzibs {
    final /* synthetic */ zzibz zza;
    private int zzb;
    private final int zzc;

    zzibr(zzibz zzibzVar) {
        Objects.requireNonNull(zzibzVar);
        this.zza = zzibzVar;
        this.zzb = 0;
        this.zzc = zzibzVar.zzb();
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        return this.zzb < this.zzc;
    }

    @Override // com.google.android.gms.internal.ads.zzibu
    public final byte zza() {
        int i = this.zzb;
        if (i >= this.zzc) {
            throw new NoSuchElementException();
        }
        this.zzb = i + 1;
        return this.zza.zza(i);
    }
}
