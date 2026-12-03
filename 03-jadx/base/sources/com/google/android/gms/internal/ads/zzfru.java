package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzfru implements zzbep {
    final /* synthetic */ zzfrv zza;

    zzfru(zzfrv zzfrvVar) {
        Objects.requireNonNull(zzfrvVar);
        this.zza = zzfrvVar;
    }

    @Override // com.google.android.gms.internal.ads.zzbep
    public final void zza(boolean z) {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzz)).booleanValue()) {
            this.zza.zzl(z);
        }
    }
}
