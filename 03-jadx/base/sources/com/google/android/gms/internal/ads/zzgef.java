package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.Set;
import java.util.concurrent.ExecutorService;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzgef {
    private final zzilo zza;
    private final zzilo zzb;
    private final ExecutorService zzc;
    private final zzilo zzd;
    private ListenableFuture zze = null;

    zzgef(zzilo zziloVar, zzilo zziloVar2, ExecutorService executorService, zzilo zziloVar3) {
        this.zza = zziloVar;
        this.zzb = zziloVar2;
        this.zzc = executorService;
        this.zzd = zziloVar3;
    }

    public final synchronized ListenableFuture zza() {
        ListenableFuture listenableFuture = this.zze;
        if (listenableFuture != null) {
            return listenableFuture;
        }
        Set set = (Set) this.zzb.zzb();
        ArrayList arrayList = new ArrayList(set.size());
        Iterator it = set.iterator();
        while (it.hasNext()) {
            arrayList.add(((zzged) it.next()).zza());
        }
        zzgph zzgphVar = (zzgph) this.zzd.zzb();
        ListenableFuture listenableFutureZzk = zzhav.zzk(zzhav.zzm(arrayList), zzgee.zza, this.zzc);
        zzgphVar.zze(2, listenableFutureZzk);
        this.zze = listenableFutureZzk;
        Iterator it2 = ((Set) this.zza.zzb()).iterator();
        while (it2.hasNext()) {
            ((zzged) it2.next()).zza();
        }
        ListenableFuture listenableFuture2 = this.zze;
        if (listenableFuture2 == null) {
            throw null;
        }
        return listenableFuture2;
    }

    public final synchronized ListenableFuture zzb() {
        ListenableFuture listenableFuture;
        listenableFuture = this.zze;
        if (listenableFuture == null) {
            throw null;
        }
        return listenableFuture;
    }
}
