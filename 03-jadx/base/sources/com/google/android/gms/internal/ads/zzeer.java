package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzeer implements zzhas {
    final /* synthetic */ zzeex zza;

    zzeer(zzeex zzeexVar) {
        Objects.requireNonNull(zzeexVar);
        this.zza = zzeexVar;
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final void zza(Throwable th) {
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final /* bridge */ /* synthetic */ void zzb(Object obj) {
        zzfjv zzfjvVar = (zzfjv) obj;
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcS)).booleanValue()) {
            this.zza.zzf().zzdQ(zzfjvVar);
        }
    }
}
