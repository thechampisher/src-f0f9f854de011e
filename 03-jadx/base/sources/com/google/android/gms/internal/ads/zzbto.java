package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzbto implements zzcff {
    final /* synthetic */ zzbst zza;
    final /* synthetic */ Object zzb;
    final /* synthetic */ zzcfb zzc;
    final /* synthetic */ zzbtr zzd;

    zzbto(zzbtr zzbtrVar, zzbst zzbstVar, Object obj, zzcfb zzcfbVar) {
        this.zza = zzbstVar;
        this.zzb = obj;
        this.zzc = zzcfbVar;
        Objects.requireNonNull(zzbtrVar);
        this.zzd = zzbtrVar;
    }

    @Override // com.google.android.gms.internal.ads.zzcff
    public final /* bridge */ /* synthetic */ void zza(Object obj) {
        com.google.android.gms.ads.internal.util.zze.zza("callJs > getEngine: Promise fulfilled");
        Object obj2 = this.zzb;
        zzcfb zzcfbVar = this.zzc;
        this.zzd.zzc(this.zza, (zzbta) obj, obj2, zzcfbVar);
    }
}
