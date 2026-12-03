package com.google.android.gms.internal.ads;

import android.os.Handler;
import java.util.concurrent.CopyOnWriteArrayList;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzaaz {
    private final CopyOnWriteArrayList zza = new CopyOnWriteArrayList();

    public final void zza(Handler handler, zzaba zzabaVar) {
        zzb(zzabaVar);
        this.zza.add(new zzaay(handler, zzabaVar));
    }

    public final void zzb(zzaba zzabaVar) {
        CopyOnWriteArrayList<zzaay> copyOnWriteArrayList = this.zza;
        for (zzaay zzaayVar : copyOnWriteArrayList) {
            if (zzaayVar.zzc() == zzabaVar) {
                zzaayVar.zza();
                copyOnWriteArrayList.remove(zzaayVar);
            }
        }
    }

    public final void zzc(final int i, final long j, final long j2) {
        for (final zzaay zzaayVar : this.zza) {
            if (!zzaayVar.zzd()) {
                zzaayVar.zzb().post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzaax
                    @Override // java.lang.Runnable
                    public final /* synthetic */ void run() {
                        zzaayVar.zzc().zzX(i, j, j2);
                    }
                });
            }
        }
    }
}
