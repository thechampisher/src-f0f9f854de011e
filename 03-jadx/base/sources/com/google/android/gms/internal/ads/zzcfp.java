package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzcfp implements Runnable {
    final /* synthetic */ String zza;
    final /* synthetic */ String zzb;
    final /* synthetic */ zzcfw zzc;

    zzcfp(zzcfw zzcfwVar, String str, String str2) {
        this.zza = str;
        this.zzb = str2;
        Objects.requireNonNull(zzcfwVar);
        this.zzc = zzcfwVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        zzcfw zzcfwVar = this.zzc;
        if (zzcfwVar.zzt() != null) {
            zzcfwVar.zzt().zzf(this.zza, this.zzb);
        }
    }
}
