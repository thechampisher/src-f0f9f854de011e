package com.google.android.gms.internal.ads;

import android.text.TextUtils;
import com.google.android.gms.common.util.Clock;
import com.google.common.util.concurrent.ListenableFuture;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzeoi {
    private final Clock zza;
    private final zzeok zzb;
    private final zzfrf zzc;
    private final LinkedHashMap zzd = new LinkedHashMap();
    private final boolean zze = ((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzhN)).booleanValue();
    private final zzelc zzf;
    private boolean zzg;
    private long zzh;
    private long zzi;

    public zzeoi(Clock clock, zzeok zzeokVar, zzelc zzelcVar, zzfrf zzfrfVar) {
        this.zza = clock;
        this.zzb = zzeokVar;
        this.zzf = zzelcVar;
        this.zzc = zzfrfVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: zzq, reason: merged with bridge method [inline-methods] */
    public final synchronized boolean zzi(zzfjk zzfjkVar) {
        zzeoh zzeohVar = (zzeoh) this.zzd.get(zzfjkVar);
        if (zzeohVar == null) {
            return false;
        }
        return zzeohVar.zzc == 8;
    }

    public final synchronized void zza() {
        this.zzi = this.zza.elapsedRealtime();
    }

    public final synchronized void zzb() {
        this.zzh = this.zza.elapsedRealtime() - this.zzi;
    }

    public final synchronized void zzc(List list) {
        this.zzi = this.zza.elapsedRealtime();
        Iterator it = list.iterator();
        while (it.hasNext()) {
            zzfjk zzfjkVar = (zzfjk) it.next();
            String str = zzfjkVar.zzw;
            if (!TextUtils.isEmpty(str)) {
                this.zzd.put(zzfjkVar, new zzeoh(str, zzfjkVar.zzaf, Integer.MAX_VALUE, 0L, null));
            }
        }
    }

    public final synchronized void zzd(zzfjk zzfjkVar) {
        this.zzh = this.zza.elapsedRealtime() - this.zzi;
        if (zzfjkVar != null) {
            this.zzf.zzi(zzfjkVar);
        }
        this.zzg = true;
    }

    final synchronized ListenableFuture zze(zzfjv zzfjvVar, zzfjk zzfjkVar, ListenableFuture listenableFuture, zzfrb zzfrbVar) {
        zzfjn zzfjnVar = zzfjvVar.zzb.zzb;
        long jElapsedRealtime = this.zza.elapsedRealtime();
        String str = zzfjkVar.zzw;
        if (str != null) {
            this.zzd.put(zzfjkVar, new zzeoh(str, zzfjkVar.zzaf, 9, 0L, null));
            zzhav.zzr(listenableFuture, new zzeog(this, jElapsedRealtime, zzfjnVar, zzfjkVar, str, zzfrbVar, zzfjvVar), zzcew.zzh);
        }
        return listenableFuture;
    }

    public final synchronized void zzf(zzfjk zzfjkVar) {
        zzeoh zzeohVar = (zzeoh) this.zzd.get(zzfjkVar);
        if (zzeohVar == null || this.zzg) {
            return;
        }
        zzeohVar.zzc = 8;
    }

    public final synchronized String zzg() {
        ArrayList arrayList;
        arrayList = new ArrayList();
        Iterator it = this.zzd.entrySet().iterator();
        while (it.hasNext()) {
            zzeoh zzeohVar = (zzeoh) ((Map.Entry) it.next()).getValue();
            if (zzeohVar.zzc != Integer.MAX_VALUE) {
                arrayList.add(zzeohVar.toString());
            }
        }
        return TextUtils.join("_", arrayList);
    }

    public final synchronized long zzh() {
        return this.zzh;
    }

    final /* synthetic */ Clock zzj() {
        return this.zza;
    }

    final /* synthetic */ zzeok zzk() {
        return this.zzb;
    }

    final /* synthetic */ zzfrf zzl() {
        return this.zzc;
    }

    final /* synthetic */ LinkedHashMap zzm() {
        return this.zzd;
    }

    final /* synthetic */ boolean zzn() {
        return this.zze;
    }

    final /* synthetic */ zzelc zzo() {
        return this.zzf;
    }

    final /* synthetic */ boolean zzp() {
        return this.zzg;
    }
}
