package com.google.android.gms.internal.ads;

import java.util.function.Supplier;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final /* synthetic */ class zzavg implements Supplier {
    private final /* synthetic */ int zzc;
    public static final /* synthetic */ zzavg zzb = new zzavg(1);
    static final /* synthetic */ zzavg zza = new zzavg(0);

    private /* synthetic */ zzavg(int i) {
        this.zzc = i;
    }

    @Override // java.util.function.Supplier
    public final /* synthetic */ Object get() {
        return this.zzc != 0 ? zzavw.zza(null) : new zzavj();
    }
}
