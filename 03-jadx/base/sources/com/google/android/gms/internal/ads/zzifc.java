package com.google.android.gms.internal.ads;

import java.util.NoSuchElementException;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzifc extends zzibs {
    final zzife zza;
    zzibu zzb;
    final /* synthetic */ zziff zzc;

    zzifc(zziff zziffVar) {
        Objects.requireNonNull(zziffVar);
        this.zzc = zziffVar;
        this.zza = new zzife(zziffVar, null);
        this.zzb = zzb();
    }

    private final zzibu zzb() {
        zzife zzifeVar = this.zza;
        if (zzifeVar.hasNext()) {
            return zzifeVar.next().iterator();
        }
        return null;
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        return this.zzb != null;
    }

    @Override // com.google.android.gms.internal.ads.zzibu
    public final byte zza() {
        zzibu zzibuVar = this.zzb;
        if (zzibuVar == null) {
            throw new NoSuchElementException();
        }
        byte bZza = zzibuVar.zza();
        if (!this.zzb.hasNext()) {
            this.zzb = zzb();
        }
        return bZza;
    }
}
