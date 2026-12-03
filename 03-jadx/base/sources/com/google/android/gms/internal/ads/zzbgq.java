package com.google.android.gms.internal.ads;

import android.content.Context;
import android.os.Binder;
import java.util.concurrent.Future;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzbgq {
    private zzbgf zza;
    private boolean zzb;
    private final Context zzc;
    private final Object zzd = new Object();

    zzbgq(Context context) {
        this.zzc = context;
    }

    final Future zza(zzbgg zzbggVar) {
        zzbgk zzbgkVar = new zzbgk(this);
        zzbgo zzbgoVar = new zzbgo(this, zzbggVar, zzbgkVar);
        zzbgp zzbgpVar = new zzbgp(this, zzbgkVar);
        synchronized (this.zzd) {
            zzbgf zzbgfVar = new zzbgf(this.zzc, com.google.android.gms.ads.internal.zzt.zzs().zza(), zzbgoVar, zzbgpVar);
            this.zza = zzbgfVar;
            zzbgfVar.checkAvailabilityAndConnect();
        }
        return zzbgkVar;
    }

    final /* synthetic */ zzbgf zzc() {
        return this.zza;
    }

    final /* synthetic */ boolean zzd() {
        return this.zzb;
    }

    final /* synthetic */ void zze(boolean z) {
        this.zzb = true;
    }

    final /* synthetic */ Object zzf() {
        return this.zzd;
    }

    final /* synthetic */ void zzb() {
        synchronized (this.zzd) {
            zzbgf zzbgfVar = this.zza;
            if (zzbgfVar == null) {
                return;
            }
            zzbgfVar.disconnect();
            this.zza = null;
            Binder.flushPendingCommands();
        }
    }
}
