package com.google.android.gms.internal.ads;

import java.io.IOException;
import java.util.List;
import org.checkerframework.dataflow.qual.SideEffectFree;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public interface zzaff {
    boolean zza(zzafg zzafgVar) throws IOException;

    default List zzb() {
        return zzgvm.zzi();
    }

    void zzc(zzafi zzafiVar);

    int zzd(zzafg zzafgVar, zzagg zzaggVar) throws IOException;

    void zze(long j, long j2);

    void zzf();

    @SideEffectFree
    default zzaff zzg() {
        return this;
    }
}
