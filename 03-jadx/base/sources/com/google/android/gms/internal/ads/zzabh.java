package com.google.android.gms.internal.ads;

import java.util.concurrent.ExecutorService;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final /* synthetic */ class zzabh implements zzds {
    static final /* synthetic */ zzabh zza = new zzabh();

    private /* synthetic */ zzabh() {
    }

    @Override // com.google.android.gms.internal.ads.zzds
    public final /* synthetic */ void zza(Object obj) {
        ((ExecutorService) obj).shutdown();
    }
}
