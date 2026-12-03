package com.google.android.gms.internal.ads;

import android.content.Context;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzepo implements zzdmt {
    final /* synthetic */ zzela zza;
    final /* synthetic */ zzfjk zzb;

    zzepo(zzepq zzepqVar, zzela zzelaVar, zzfjk zzfjkVar) {
        this.zza = zzelaVar;
        this.zzb = zzfjkVar;
        Objects.requireNonNull(zzepqVar);
    }

    @Override // com.google.android.gms.internal.ads.zzdmt
    public final void zza(boolean z, Context context, zzdcj zzdcjVar) throws zzdms {
        try {
            zzflb zzflbVar = (zzflb) this.zza.zzb;
            zzflbVar.zzs(z);
            zzflbVar.zzm();
        } catch (zzfkk e) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzj("Cannot show rewarded video.", e);
            throw new zzdms(e.getCause());
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdmt
    public final zzfjk zzb() {
        return this.zzb;
    }
}
