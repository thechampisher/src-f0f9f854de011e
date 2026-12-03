package com.google.android.gms.internal.ads;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.concurrent.BlockingQueue;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzatb implements zzasn {
    private final Map zza = new HashMap();
    private final zzasa zzb;
    private final BlockingQueue zzc;
    private final zzasf zzd;

    zzatb(zzasa zzasaVar, BlockingQueue blockingQueue, zzasf zzasfVar) {
        this.zzd = zzasfVar;
        this.zzb = zzasaVar;
        this.zzc = blockingQueue;
    }

    @Override // com.google.android.gms.internal.ads.zzasn
    public final void zza(zzaso zzasoVar, zzasu zzasuVar) {
        List list;
        zzarx zzarxVar = zzasuVar.zzb;
        if (zzarxVar == null || zzarxVar.zza(System.currentTimeMillis())) {
            zzb(zzasoVar);
            return;
        }
        String strZzi = zzasoVar.zzi();
        synchronized (this) {
            list = (List) this.zza.remove(strZzi);
        }
        if (list != null) {
            if (zzata.zzb) {
                zzata.zza("Releasing %d waiting requests for cacheKey=%s.", Integer.valueOf(list.size()), strZzi);
            }
            Iterator it = list.iterator();
            while (it.hasNext()) {
                this.zzd.zza((zzaso) it.next(), zzasuVar, null);
            }
        }
    }

    @Override // com.google.android.gms.internal.ads.zzasn
    public final synchronized void zzb(zzaso zzasoVar) {
        Map map = this.zza;
        String strZzi = zzasoVar.zzi();
        List list = (List) map.remove(strZzi);
        if (list == null || list.isEmpty()) {
            return;
        }
        if (zzata.zzb) {
            zzata.zza("%d waiting requests for cacheKey=%s; resend to network", Integer.valueOf(list.size()), strZzi);
        }
        zzaso zzasoVar2 = (zzaso) list.remove(0);
        map.put(strZzi, list);
        zzasoVar2.zzu(this);
        try {
            this.zzc.put(zzasoVar2);
        } catch (InterruptedException e) {
            zzata.zzc("Couldn't add request to queue. %s", e.toString());
            Thread.currentThread().interrupt();
            this.zzb.zza();
        }
    }

    final synchronized boolean zzc(zzaso zzasoVar) {
        Map map = this.zza;
        String strZzi = zzasoVar.zzi();
        if (!map.containsKey(strZzi)) {
            map.put(strZzi, null);
            zzasoVar.zzu(this);
            if (zzata.zzb) {
                zzata.zzb("new request, sending to network %s", strZzi);
            }
            return false;
        }
        List arrayList = (List) map.get(strZzi);
        if (arrayList == null) {
            arrayList = new ArrayList();
        }
        zzasoVar.zzc("waiting-for-response");
        arrayList.add(zzasoVar);
        map.put(strZzi, arrayList);
        if (zzata.zzb) {
            zzata.zzb("Request for cacheKey=%s is in flight, putting on hold.", strZzi);
        }
        return true;
    }
}
