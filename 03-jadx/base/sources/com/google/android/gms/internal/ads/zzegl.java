package com.google.android.gms.internal.ads;

import android.content.Context;
import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzegl {
    private final zzcmo zza;
    private final Context zzb;
    private final Executor zzc;

    zzegl(zzcmo zzcmoVar, Context context, Executor executor) {
        this.zza = zzcmoVar;
        this.zzb = context;
        this.zzc = executor;
    }

    public final void zza() {
        this.zzc.execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzegk
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zzb();
            }
        });
    }

    final /* synthetic */ void zzb() {
        zzegn zzegnVarZzh = this.zza.zzh();
        zzegnVarZzh.zzb(this.zzb);
        zzegnVarZzh.zza().zza().zza();
    }
}
