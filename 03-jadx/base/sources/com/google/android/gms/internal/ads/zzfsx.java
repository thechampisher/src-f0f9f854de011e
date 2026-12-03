package com.google.android.gms.internal.ads;

import com.google.android.gms.common.util.Clock;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzfsx implements Runnable {
    final /* synthetic */ zzftc zza;

    zzfsx(zzftc zzftcVar) {
        Objects.requireNonNull(zzftcVar);
        this.zza = zzftcVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        zzftc zzftcVar = this.zza;
        if (zzftcVar.zzJ() != null) {
            zzfsg zzfsgVarZzJ = zzftcVar.zzJ();
            Clock clockZzK = zzftcVar.zzK();
            zzfsgVarZzJ.zzj(clockZzK.currentTimeMillis(), zzftcVar.zzL(), zzftcVar.zze.zzd, zzftcVar.zzI());
        }
    }
}
