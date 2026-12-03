package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzazq implements Runnable {
    final /* synthetic */ zzazr zza;

    zzazq(zzazr zzazrVar) {
        Objects.requireNonNull(zzazrVar);
        this.zza = zzazrVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        zzazr zzazrVar = this.zza;
        synchronized (zzazrVar.zzp()) {
            if (zzazrVar.zzq()) {
                return;
            }
            zzazrVar.zzr(true);
            try {
                zzazrVar.zzn();
            } catch (Exception e) {
                this.zza.zzo().zzc(2023, -1L, e);
            }
            zzazr zzazrVar2 = this.zza;
            synchronized (zzazrVar2.zzp()) {
                zzazrVar2.zzr(false);
            }
        }
    }
}
