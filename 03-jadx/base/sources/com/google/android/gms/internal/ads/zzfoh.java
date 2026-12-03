package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;
import java.util.Arrays;
import java.util.Collections;
import java.util.concurrent.ScheduledExecutorService;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public abstract class zzfoh {
    private static final ListenableFuture zza = zzhav.zza(null);
    private final zzhbf zzb;
    private final ScheduledExecutorService zzc;
    private final zzfoi zzd;

    public zzfoh(zzhbf zzhbfVar, ScheduledExecutorService scheduledExecutorService, zzfoi zzfoiVar) {
        this.zzb = zzhbfVar;
        this.zzc = scheduledExecutorService;
        this.zzd = zzfoiVar;
    }

    public final zzfog zza(Object obj, ListenableFuture listenableFuture) {
        return new zzfog(this, obj, null, listenableFuture, Collections.singletonList(listenableFuture), listenableFuture, null);
    }

    public final zzfny zzb(Object obj, ListenableFuture... listenableFutureArr) {
        return new zzfny(this, obj, Arrays.asList(listenableFutureArr), null);
    }

    protected abstract String zzc(Object obj);

    final /* synthetic */ zzhbf zze() {
        return this.zzb;
    }

    final /* synthetic */ ScheduledExecutorService zzf() {
        return this.zzc;
    }

    final /* synthetic */ zzfoi zzg() {
        return this.zzd;
    }
}
