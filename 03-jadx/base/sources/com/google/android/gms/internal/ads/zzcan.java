package com.google.android.gms.internal.ads;

import android.content.Context;
import java.util.Objects;
import java.util.WeakHashMap;
import java.util.concurrent.Callable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzcan implements Callable {
    final /* synthetic */ Context zza;
    final /* synthetic */ zzcap zzb;

    zzcan(zzcap zzcapVar, Context context) {
        this.zza = context;
        Objects.requireNonNull(zzcapVar);
        this.zzb = zzcapVar;
    }

    /* JADX WARN: Code duplicated, block: B:8:0x0038  */
    @Override // java.util.concurrent.Callable
    public final /* bridge */ /* synthetic */ Object call() throws Exception {
        zzcam zzcamVarZza;
        zzcap zzcapVar = this.zzb;
        WeakHashMap weakHashMapZzb = zzcapVar.zzb();
        Context context = this.zza;
        zzcao zzcaoVar = (zzcao) weakHashMapZzb.get(context);
        if (zzcaoVar != null) {
            if (zzcaoVar.zza + ((Long) zzbjk.zzd.zze()).longValue() < com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis()) {
                zzcamVarZza = new zzcal(context).zza();
            } else {
                zzcamVarZza = new zzcal(context, zzcaoVar.zzb).zza();
            }
        } else {
            zzcamVarZza = new zzcal(context).zza();
        }
        zzcapVar.zzb().put(context, new zzcao(zzcapVar, zzcamVarZza));
        return zzcamVarZza;
    }
}
