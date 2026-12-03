package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzbsv implements zzcfd {
    final /* synthetic */ zzbst zza;

    zzbsv(zzbsy zzbsyVar, zzbst zzbstVar) {
        this.zza = zzbstVar;
        Objects.requireNonNull(zzbsyVar);
    }

    @Override // com.google.android.gms.internal.ads.zzcfd
    public final void zza() {
        com.google.android.gms.ads.internal.util.zze.zza("Rejecting reference for JS Engine.");
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zziF)).booleanValue()) {
            this.zza.zzh(new IllegalStateException("Unable to create JS engine reference."), "SdkJavascriptFactory.createNewReference.FailureCallback");
        } else {
            this.zza.zzg();
        }
    }
}
