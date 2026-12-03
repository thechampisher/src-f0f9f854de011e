package com.google.android.gms.internal.ads;

import android.content.Context;
import com.google.common.util.concurrent.ListenableFuture;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.Callable;
import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfrf {
    private final Context zza;
    private final Executor zzb;
    private final zzhbg zzc;
    private final com.google.android.gms.ads.internal.util.client.zzu zzd;
    private final zzfqx zze;
    private final zzfpm zzf;
    private final zzcml zzg;

    zzfrf(Context context, Executor executor, zzhbg zzhbgVar, com.google.android.gms.ads.internal.util.client.zzu zzuVar, zzfqx zzfqxVar, zzfpm zzfpmVar, zzcml zzcmlVar) {
        this.zza = context;
        this.zzb = executor;
        this.zzc = zzhbgVar;
        this.zzd = zzuVar;
        this.zze = zzfqxVar;
        this.zzf = zzfpmVar;
        this.zzg = zzcmlVar;
    }

    public final void zza(List list, com.google.android.gms.ads.internal.util.client.zzv zzvVar) {
        Iterator it = list.iterator();
        while (it.hasNext()) {
            zzb((String) it.next(), zzvVar, null, null);
        }
    }

    public final void zzb(final String str, com.google.android.gms.ads.internal.util.client.zzv zzvVar, zzfpj zzfpjVar, zzdel zzdelVar) {
        ListenableFuture listenableFutureZzc;
        zzfoz zzfozVarZzn = null;
        if (zzfpm.zza() && ((Boolean) zzbjo.zzd.zze()).booleanValue()) {
            zzfozVarZzn = zzfoz.zzn(this.zza, 14);
            zzfozVarZzn.zza();
        }
        if (zzvVar != null) {
            listenableFutureZzc = new zzfqw(zzvVar.zza(), this.zzd, this.zzc, this.zze, this.zzg).zza(str);
        } else {
            listenableFutureZzc = this.zzc.submit(new Callable() { // from class: com.google.android.gms.internal.ads.zzfre
                @Override // java.util.concurrent.Callable
                public final /* synthetic */ Object call() {
                    return this.zza.zzc(str);
                }
            });
        }
        zzhav.zzr(listenableFutureZzc, new zzfrd(this, zzfozVarZzn, zzfpjVar, zzdelVar), this.zzb);
    }

    final /* synthetic */ com.google.android.gms.ads.internal.util.client.zzt zzc(String str) {
        if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzkg)).booleanValue() || (!com.google.android.gms.ads.internal.zzt.zzc().zzh(str) && !com.google.android.gms.ads.internal.zzt.zzc().zzi(str))) {
            return this.zzd.zzc(str, null);
        }
        String strZzb = this.zzg.zzb();
        HashMap map = new HashMap();
        if (strZzb != null) {
            map.put((String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzkh), strZzb);
        }
        return this.zzd.zzc(str, map);
    }

    final /* synthetic */ com.google.android.gms.ads.internal.util.client.zzu zzd() {
        return this.zzd;
    }

    final /* synthetic */ zzfpm zze() {
        return this.zzf;
    }
}
