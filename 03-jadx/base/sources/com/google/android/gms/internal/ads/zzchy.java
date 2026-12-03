package com.google.android.gms.internal.ads;

import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzchy implements Iterable {
    private final List zza = new ArrayList();

    @Override // java.lang.Iterable
    public final Iterator iterator() {
        return this.zza.iterator();
    }

    public final boolean zza(zzcgs zzcgsVar) {
        ArrayList arrayList = new ArrayList();
        Iterator it = iterator();
        while (it.hasNext()) {
            zzchx zzchxVar = (zzchx) it.next();
            if (zzchxVar.zza == zzcgsVar) {
                arrayList.add(zzchxVar);
            }
        }
        if (arrayList.isEmpty()) {
            return false;
        }
        Iterator it2 = arrayList.iterator();
        while (it2.hasNext()) {
            ((zzchx) it2.next()).zzb.zzl();
        }
        return true;
    }

    final zzchx zzb(zzcgs zzcgsVar) {
        Iterator it = iterator();
        while (it.hasNext()) {
            zzchx zzchxVar = (zzchx) it.next();
            if (zzchxVar.zza == zzcgsVar) {
                return zzchxVar;
            }
        }
        return null;
    }

    public final void zzc(zzchx zzchxVar) {
        this.zza.add(zzchxVar);
    }

    public final void zzd(zzchx zzchxVar) {
        this.zza.remove(zzchxVar);
    }
}
