package com.google.android.gms.internal.ads;

import android.content.Context;
import android.os.Handler;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzack {
    private final Context zza;
    private boolean zzb;
    private zzve zzc = zzve.zzb;
    private final zzuq zzd;
    private Handler zze;
    private zzadx zzf;

    public zzack(Context context) {
        this.zza = context;
        this.zzd = new zzuk(context, null, null);
    }

    public final zzack zza(zzve zzveVar) {
        this.zzc = zzveVar;
        return this;
    }

    public final zzack zzb(Handler handler) {
        this.zze = handler;
        return this;
    }

    public final zzack zzc(zzadx zzadxVar) {
        this.zzf = zzadxVar;
        return this;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0010  */
    public final zzacm zzd() {
        boolean z;
        zzgsj.zzi(!this.zzb);
        Handler handler = this.zze;
        if (handler == null && this.zzf == null) {
            z = true;
        } else {
            z = false;
            if (handler != null && this.zzf != null) {
                z = true;
            }
        }
        zzgsj.zzi(z);
        this.zzb = true;
        return new zzacm(this);
    }

    final /* synthetic */ Context zze() {
        return this.zza;
    }

    final /* synthetic */ zzve zzf() {
        return this.zzc;
    }

    final /* synthetic */ zzuq zzg() {
        return this.zzd;
    }

    final /* synthetic */ Handler zzh() {
        return this.zze;
    }

    final /* synthetic */ zzadx zzi() {
        return this.zzf;
    }
}
