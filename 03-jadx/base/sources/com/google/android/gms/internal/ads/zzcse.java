package com.google.android.gms.internal.ads;

import android.content.Context;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcse implements zzdcr {
    private final zzflb zza;

    public zzcse(zzflb zzflbVar) {
        this.zza = zzflbVar;
    }

    @Override // com.google.android.gms.internal.ads.zzdcr
    public final void zza(Context context) {
        try {
            this.zza.zzi();
        } catch (zzfkk e) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzj("Cannot invoke onPause for the mediation adapter.", e);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdcr
    public final void zzb(Context context) {
        try {
            zzflb zzflbVar = this.zza;
            zzflbVar.zzj();
            if (context != null) {
                zzflbVar.zzp(context);
            }
        } catch (zzfkk e) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzj("Cannot invoke onResume for the mediation adapter.", e);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdcr
    public final void zzc(Context context) {
        try {
            this.zza.zzf();
        } catch (zzfkk e) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzj("Cannot invoke onDestroy for the mediation adapter.", e);
        }
    }
}
