package com.google.android.gms.internal.ads;

import android.os.Handler;
import java.util.concurrent.CopyOnWriteArrayList;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zztr {
    public final int zza;
    public final zzwt zzb;
    private final CopyOnWriteArrayList zzc;

    public zztr() {
        this(new CopyOnWriteArrayList(), 0, null);
    }

    private zztr(CopyOnWriteArrayList copyOnWriteArrayList, int i, zzwt zzwtVar) {
        this.zzc = copyOnWriteArrayList;
        this.zza = 0;
        this.zzb = zzwtVar;
    }

    public final zztr zza(int i, zzwt zzwtVar) {
        return new zztr(this.zzc, 0, zzwtVar);
    }

    public final void zzb(Handler handler, zzts zztsVar) {
        this.zzc.add(new zztq(handler, zztsVar));
    }

    public final void zzc(zzts zztsVar) {
        CopyOnWriteArrayList<zztq> copyOnWriteArrayList = this.zzc;
        for (zztq zztqVar : copyOnWriteArrayList) {
            if (zztqVar.zza == zztsVar) {
                copyOnWriteArrayList.remove(zztqVar);
            }
        }
    }
}
