package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzdoj implements zzhas {
    final /* synthetic */ String zza = "Google";
    final /* synthetic */ zzdot zzb;

    zzdoj(zzdot zzdotVar, String str, boolean z) {
        Objects.requireNonNull(zzdotVar);
        this.zzb = zzdotVar;
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final void zza(Throwable th) {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgs)).booleanValue()) {
            com.google.android.gms.ads.internal.zzt.zzh().zzh(th, "omid native display exp");
        }
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final /* bridge */ /* synthetic */ void zzb(Object obj) {
        zzdot zzdotVar = this.zzb;
        zzdotVar.zzZ().zzo((zzcjz) obj);
        String str = this.zza;
        zzcfb zzcfbVarZzY = zzdotVar.zzZ().zzY();
        zzeks zzeksVarZzL = zzdotVar.zzL(str, true);
        if (zzeksVarZzL != null && zzcfbVarZzY != null) {
            zzcfbVarZzY.zzc(zzeksVarZzL);
        } else if (zzcfbVarZzY != null) {
            zzcfbVarZzY.cancel(false);
        }
    }
}
