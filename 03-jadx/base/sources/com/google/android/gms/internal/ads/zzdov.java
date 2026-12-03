package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdov {
    private zzblg zza;

    public zzdov(zzdog zzdogVar) {
        this.zza = zzdogVar;
    }

    public final synchronized zzblg zza() {
        return this.zza;
    }

    public final synchronized void zzb(zzblg zzblgVar) {
        this.zza = zzblgVar;
    }
}
