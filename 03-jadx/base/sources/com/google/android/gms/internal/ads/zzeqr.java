package com.google.android.gms.internal.ads;

import android.content.Context;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzeqr implements zzdmt {
    final /* synthetic */ zzfjk zza;

    zzeqr(zzequ zzequVar, zzfjk zzfjkVar) {
        this.zza = zzfjkVar;
        Objects.requireNonNull(zzequVar);
    }

    @Override // com.google.android.gms.internal.ads.zzdmt
    public final void zza(boolean z, Context context, zzdcj zzdcjVar) {
    }

    @Override // com.google.android.gms.internal.ads.zzdmt
    public final zzfjk zzb() {
        return this.zza;
    }
}
