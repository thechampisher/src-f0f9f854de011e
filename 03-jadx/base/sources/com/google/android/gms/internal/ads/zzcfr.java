package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzcfr implements Runnable {
    final /* synthetic */ int zza;
    final /* synthetic */ int zzb;
    final /* synthetic */ zzcfw zzc;

    zzcfr(zzcfw zzcfwVar, int i, int i2) {
        this.zza = i;
        this.zzb = i2;
        Objects.requireNonNull(zzcfwVar);
        this.zzc = zzcfwVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        zzcfw zzcfwVar = this.zzc;
        if (zzcfwVar.zzt() != null) {
            zzcfwVar.zzt().zzj(this.zza, this.zzb);
        }
    }
}
