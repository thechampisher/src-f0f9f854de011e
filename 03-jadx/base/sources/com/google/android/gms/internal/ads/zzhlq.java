package com.google.android.gms.internal.ads;

import java.util.concurrent.atomic.AtomicReference;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhlq {
    private static final zzhlq zza = new zzhlq();
    private static final zzhlp zzb = new zzhlp(null);
    private final AtomicReference zzc = new AtomicReference();

    public static zzhlq zza() {
        return zza;
    }

    public final zzhli zzb() {
        zzhli zzhliVar = (zzhli) this.zzc.get();
        return zzhliVar == null ? zzb : zzhliVar;
    }
}
