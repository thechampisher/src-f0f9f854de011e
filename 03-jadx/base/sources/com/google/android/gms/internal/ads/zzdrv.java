package com.google.android.gms.internal.ads;

import android.os.Bundle;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzdrv implements zzhas {
    final /* synthetic */ zzcfb zza;

    zzdrv(zzdsh zzdshVar, zzcfb zzcfbVar) {
        this.zza = zzcfbVar;
        Objects.requireNonNull(zzdshVar);
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final void zza(Throwable th) {
        int i = com.google.android.gms.ads.internal.util.zze.zza;
        com.google.android.gms.ads.internal.util.client.zzo.zzf("Failed to load media data due to video view load failure.");
        this.zza.zzd(th);
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final /* bridge */ /* synthetic */ void zzb(Object obj) {
        zzcjz zzcjzVar = (zzcjz) obj;
        if (zzcjzVar == null) {
            this.zza.zzd(new zzeom(1, "Missing webview from video view future."));
            return;
        }
        final zzcfb zzcfbVar = this.zza;
        zzcjzVar.zzab("/video", new zzchr(new zzchq() { // from class: com.google.android.gms.internal.ads.zzdru
            @Override // com.google.android.gms.internal.ads.zzchq
            public final /* synthetic */ void zza(String str) {
                Bundle bundle = new Bundle();
                bundle.putString("mediaUrl", str);
                zzcfbVar.zzc(bundle);
            }
        }));
        zzcjzVar.zzI();
    }
}
