package com.google.android.gms.internal.ads;

import java.lang.ref.WeakReference;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzdev implements Runnable {
    private final WeakReference zza;

    @Override // java.lang.Runnable
    public final void run() {
        zzdex zzdexVar = (zzdex) this.zza.get();
        if (zzdexVar != null) {
            zzdexVar.zzs(zzdeu.zza);
        }
    }
}
