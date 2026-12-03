package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;
import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzeft implements zzefv {
    private final Map zza;
    private final zzhbf zzb;
    private final zzdfa zzc;

    public zzeft(Map map, zzhbf zzhbfVar, zzdfa zzdfaVar) {
        this.zza = map;
        this.zzb = zzhbfVar;
        this.zzc = zzdfaVar;
    }

    @Override // com.google.android.gms.internal.ads.zzefv
    public final ListenableFuture zza(final zzcai zzcaiVar) {
        this.zzc.zzdP(zzcaiVar);
        ListenableFuture listenableFutureZzc = zzhav.zzc(new zzedi(3));
        for (String str : ((String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzjv)).split(",")) {
            final zzimj zzimjVar = (zzimj) this.zza.get(str.trim());
            if (zzimjVar != null) {
                listenableFutureZzc = zzhav.zzh(listenableFutureZzc, zzedi.class, new zzhad() { // from class: com.google.android.gms.internal.ads.zzefs
                    @Override // com.google.android.gms.internal.ads.zzhad
                    public final /* synthetic */ ListenableFuture zza(Object obj) {
                        return ((zzefv) zzimjVar.zzb()).zza(zzcaiVar);
                    }
                }, this.zzb);
            }
        }
        zzhav.zzr(listenableFutureZzc, new zzefr(this), zzcew.zzh);
        return listenableFutureZzc;
    }

    final /* synthetic */ zzdfa zzb() {
        return this.zzc;
    }
}
