package com.google.android.gms.internal.ads;

import java.util.Set;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdcf extends zzdhu implements zzdca {
    public zzdcf(Set set) {
        super(set);
    }

    @Override // com.google.android.gms.internal.ads.zzdca
    public final void zzc(final com.google.android.gms.ads.internal.client.zze zzeVar) {
        zzs(new zzdht() { // from class: com.google.android.gms.internal.ads.zzdce
            @Override // com.google.android.gms.internal.ads.zzdht
            public final /* synthetic */ void zza(Object obj) {
                ((zzdcm) obj).zzj(zzeVar);
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzdca
    public final void zzd(final zzdms zzdmsVar) {
        zzs(new zzdht() { // from class: com.google.android.gms.internal.ads.zzdcc
            @Override // com.google.android.gms.internal.ads.zzdht
            public final /* synthetic */ void zza(Object obj) {
                zzdcm zzdcmVar = (zzdcm) obj;
                String message = zzdmsVar.getMessage();
                if (message == null) {
                    message = "Internal show error.";
                }
                zzdcmVar.zzj(zzflf.zzd(12, message, null));
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzdca
    public final void zze() {
        zzs(zzdcd.zza);
    }
}
