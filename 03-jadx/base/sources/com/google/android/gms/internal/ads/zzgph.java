package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzgph {
    private final zzgeh zza;
    private final zzgbo zzb;

    zzgph(zzgbo zzgboVar, zzgeh zzgehVar) {
        this.zza = zzgehVar;
        this.zzb = zzgboVar;
    }

    public final zzgpf zza(int i) {
        return new zzgpf(i, this.zzb, this.zza);
    }

    public final void zzb(int i) {
        this.zza.zzb(i - 1, -1L, null, null);
    }

    public final void zzc(int i, String str) {
        this.zza.zzb(i - 1, -1L, null, str);
    }

    public final void zzd(int i, Throwable th) {
        this.zza.zzb(i - 1, -1L, th, null);
    }

    public final ListenableFuture zze(int i, ListenableFuture listenableFuture) {
        zzgpf zzgpfVarZza = zza(i);
        zzgpfVarZza.zza();
        zzhav.zzr(listenableFuture, new zzgpg(this, zzgpfVarZza), zzhbm.zza());
        return listenableFuture;
    }

    public final void zzf(int i, Runnable runnable) {
        zzgpf zzgpfVarZza = zza(i);
        try {
            zzgpfVarZza.zza();
            runnable.run();
            zzgpfVarZza.zzc();
        } catch (Throwable th) {
            try {
                zzgpfVarZza.zzb(th);
                throw th;
            } catch (Throwable th2) {
                zzgpfVarZza.zzc();
                throw th2;
            }
        }
    }
}
