package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcxg implements zzeoj {
    public final List zza;

    public zzcxg(zzcwy zzcwyVar) {
        this.zza = Collections.singletonList(zzhav.zza(zzcwyVar));
    }

    public zzcxg(List list) {
        this.zza = list;
    }

    public static zzekx zza(zzend zzendVar) {
        return new zzeky(zzendVar, zzcxf.zza);
    }

    public static zzekx zzb(zzekx zzekxVar) {
        return new zzeky(zzekxVar, zzcxe.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzeoj
    public final void zzm() {
        Iterator it = this.zza.iterator();
        while (it.hasNext()) {
            zzhav.zzr((ListenableFuture) it.next(), new zzcxd(this), zzhbm.zza());
        }
    }
}
