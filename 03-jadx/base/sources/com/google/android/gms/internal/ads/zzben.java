package com.google.android.gms.internal.ads;

import java.util.Iterator;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzben implements Runnable {
    final /* synthetic */ zzbeo zza;

    zzben(zzbeo zzbeoVar) {
        Objects.requireNonNull(zzbeoVar);
        this.zza = zzbeoVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        zzbeo zzbeoVar = this.zza;
        synchronized (zzbeoVar.zzf()) {
            if (zzbeoVar.zzg().get() && zzbeoVar.zzh()) {
                zzbeoVar.zzg().set(false);
                int i = com.google.android.gms.ads.internal.util.zze.zza;
                com.google.android.gms.ads.internal.util.client.zzo.zzd("App went background");
                Iterator it = zzbeoVar.zzi().iterator();
                while (it.hasNext()) {
                    try {
                        ((zzbep) it.next()).zza(false);
                    } catch (Exception e) {
                        com.google.android.gms.ads.internal.util.client.zzo.zzg("", e);
                    }
                }
            } else {
                int i2 = com.google.android.gms.ads.internal.util.zze.zza;
                com.google.android.gms.ads.internal.util.client.zzo.zzd("App is still foreground");
            }
        }
    }
}
