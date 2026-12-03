package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;
import java.util.List;
import java.util.Objects;
import java.util.concurrent.Callable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfny {
    final /* synthetic */ zzfoh zza;
    private final Object zzb;
    private final List zzc;

    /* synthetic */ zzfny(zzfoh zzfohVar, Object obj, List list, byte[] bArr) {
        Objects.requireNonNull(zzfohVar);
        this.zza = zzfohVar;
        this.zzb = obj;
        this.zzc = list;
    }

    public final zzfog zza(Callable callable) {
        List list = this.zzc;
        zzhau zzhauVarZzp = zzhav.zzp(list);
        ListenableFuture listenableFutureZza = zzhauVarZzp.zza(zzfnx.zza, zzcew.zzh);
        zzfoh zzfohVar = this.zza;
        return new zzfog(zzfohVar, this.zzb, null, listenableFutureZza, list, zzhauVarZzp.zza(callable, zzfohVar.zze()), null);
    }
}
