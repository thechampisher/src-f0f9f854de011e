package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzbfz implements zzbep {
    final /* synthetic */ zzbgc zza;

    zzbfz(zzbgc zzbgcVar) {
        Objects.requireNonNull(zzbgcVar);
        this.zza = zzbgcVar;
    }

    @Override // com.google.android.gms.internal.ads.zzbep
    public final void zza(boolean z) {
        if (z) {
            this.zza.zzf();
        } else {
            this.zza.zzg();
        }
    }
}
