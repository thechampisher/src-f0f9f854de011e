package com.google.android.gms.internal.ads;

import android.content.Context;
import com.google.android.gms.ads.AdFormat;
import com.google.android.gms.dynamic.ObjectWrapper;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzemv implements zzdmt {
    private final zzfjk zza;
    private final zzbwg zzb;
    private final AdFormat zzc;
    private zzdco zzd = null;

    zzemv(zzfjk zzfjkVar, zzbwg zzbwgVar, AdFormat adFormat) {
        this.zza = zzfjkVar;
        this.zzb = zzbwgVar;
        this.zzc = adFormat;
    }

    @Override // com.google.android.gms.internal.ads.zzdmt
    public final void zza(boolean z, Context context, zzdcj zzdcjVar) throws zzdms {
        boolean zZzk;
        try {
            AdFormat adFormat = AdFormat.BANNER;
            int iOrdinal = this.zzc.ordinal();
            if (iOrdinal == 1) {
                zZzk = this.zzb.zzk(ObjectWrapper.wrap(context));
            } else {
                if (iOrdinal != 2) {
                    if (iOrdinal == 5) {
                        zZzk = this.zzb.zzt(ObjectWrapper.wrap(context));
                    }
                    throw new zzdms("Adapter failed to show.");
                }
                zZzk = this.zzb.zzm(ObjectWrapper.wrap(context));
            }
            if (zZzk) {
                zzdco zzdcoVar = this.zzd;
                if (zzdcoVar == null) {
                    return;
                }
                if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzch)).booleanValue() || this.zza.zzY != 2) {
                    return;
                }
                zzdcoVar.zza();
                return;
            }
            throw new zzdms("Adapter failed to show.");
        } catch (Throwable th) {
            throw new zzdms(th);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdmt
    public final zzfjk zzb() {
        return this.zza;
    }

    public final void zzc(zzdco zzdcoVar) {
        this.zzd = zzdcoVar;
    }
}
