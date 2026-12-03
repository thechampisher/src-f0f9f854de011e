package com.google.android.gms.internal.ads;

import android.content.Context;
import android.view.View;
import java.util.Map;
import java.util.Set;
import java.util.WeakHashMap;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdjx extends zzdhu implements zzbdv {
    private final Map zzb;
    private final Context zzc;
    private final zzfjk zzd;

    public zzdjx(Context context, Set set, zzfjk zzfjkVar) {
        super(set);
        this.zzb = new WeakHashMap(1);
        this.zzc = context;
        this.zzd = zzfjkVar;
    }

    public final synchronized void zza(View view) {
        Map map = this.zzb;
        zzbdx zzbdxVar = (zzbdx) map.get(view);
        if (zzbdxVar == null) {
            zzbdx zzbdxVar2 = new zzbdx(this.zzc, view);
            zzbdxVar2.zza(this);
            map.put(view, zzbdxVar2);
            zzbdxVar = zzbdxVar2;
        }
        if (this.zzd.zzX) {
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzca)).booleanValue()) {
                zzbdxVar.zzd(((Long) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzbZ)).longValue());
                return;
            }
        }
        zzbdxVar.zze();
    }

    public final synchronized void zzb(View view) {
        Map map = this.zzb;
        if (map.containsKey(view)) {
            ((zzbdx) map.get(view)).zzb(this);
            map.remove(view);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbdv
    public final synchronized void zzdj(final zzbdu zzbduVar) {
        zzs(new zzdht() { // from class: com.google.android.gms.internal.ads.zzdjw
            @Override // com.google.android.gms.internal.ads.zzdht
            public final /* synthetic */ void zza(Object obj) {
                ((zzbdv) obj).zzdj(zzbduVar);
            }
        });
    }
}
