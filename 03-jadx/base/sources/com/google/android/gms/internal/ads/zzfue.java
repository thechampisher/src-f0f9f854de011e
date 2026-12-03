package com.google.android.gms.internal.ads;

import java.util.Objects;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzfue implements Runnable {
    final /* synthetic */ zzfuf zza;

    zzfue(zzfuf zzfufVar) {
        Objects.requireNonNull(zzfufVar);
        this.zza = zzfufVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        zzfuf zzfufVar = this.zza;
        AtomicBoolean atomicBooleanZzf = zzfufVar.zzf();
        float fZzc = zzfufVar.zzc();
        atomicBooleanZzf.set(false);
        if (((Float) zzfufVar.zze().getAndSet(Float.valueOf(fZzc))).floatValue() != fZzc) {
            zzfufVar.zzd().post(new zzfud(this, fZzc));
        }
    }
}
