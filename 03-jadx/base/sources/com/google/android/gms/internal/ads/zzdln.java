package com.google.android.gms.internal.ads;

import android.view.View;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdln implements zzilu {
    private final zzdli zza;

    private zzdln(zzdli zzdliVar) {
        this.zza = zzdliVar;
    }

    public static zzdln zzc(zzdli zzdliVar) {
        return new zzdln(zzdliVar);
    }

    public final View zza() {
        return this.zza.zzd();
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* synthetic */ Object zzb() {
        return this.zza.zzd();
    }
}
