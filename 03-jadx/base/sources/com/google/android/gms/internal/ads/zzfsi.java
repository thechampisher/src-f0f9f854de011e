package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzfsi implements zzbep {
    final /* synthetic */ zzfsk zza;

    zzfsi(zzfsk zzfskVar) {
        Objects.requireNonNull(zzfskVar);
        this.zza = zzfskVar;
    }

    @Override // com.google.android.gms.internal.ads.zzbep
    public final void zza(boolean z) {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzz)).booleanValue()) {
            this.zza.zzj(z);
        }
    }
}
