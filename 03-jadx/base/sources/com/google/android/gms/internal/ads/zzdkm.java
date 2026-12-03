package com.google.android.gms.internal.ads;

import java.util.Set;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdkm extends zzdhu implements zzbpn {
    public zzdkm(Set set) {
        super(set);
    }

    @Override // com.google.android.gms.internal.ads.zzbpn
    public final synchronized void zza() {
        zzs(zzdkl.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzbpn
    public final void zzb(final zzcbg zzcbgVar) {
        zzs(new zzdht() { // from class: com.google.android.gms.internal.ads.zzdkj
            @Override // com.google.android.gms.internal.ads.zzdht
            public final /* synthetic */ void zza(Object obj) {
                ((zzbpn) obj).zzb(zzcbgVar);
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzbpn
    public final void zzc() {
        zzs(zzdkk.zza);
    }
}
