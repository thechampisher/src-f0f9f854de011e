package com.google.android.gms.internal.ads;

import android.content.Context;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzemw implements zzdmt {
    final /* synthetic */ zzela zza;
    final /* synthetic */ zzfjk zzb;
    final /* synthetic */ zzemx zzc;

    zzemw(zzemx zzemxVar, zzela zzelaVar, zzfjk zzfjkVar) {
        this.zza = zzelaVar;
        this.zzb = zzfjkVar;
        Objects.requireNonNull(zzemxVar);
        this.zzc = zzemxVar;
    }

    @Override // com.google.android.gms.internal.ads.zzdmt
    public final void zza(boolean z, Context context, zzdcj zzdcjVar) throws zzdms {
        try {
            zzflb zzflbVar = (zzflb) this.zza.zzb;
            zzflbVar.zzs(z);
            if (this.zzc.zzc().clientJarVersion < ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzbt)).intValue()) {
                zzflbVar.zzd();
            } else {
                zzflbVar.zze(context);
            }
        } catch (zzfkk e) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzh("Cannot show interstitial.");
            throw new zzdms(e.getCause());
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdmt
    public final zzfjk zzb() {
        return this.zzb;
    }
}
