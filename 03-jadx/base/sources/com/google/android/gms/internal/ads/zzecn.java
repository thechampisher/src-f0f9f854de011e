package com.google.android.gms.internal.ads;

import com.google.android.gms.ads.AdListener;
import com.google.android.gms.ads.LoadAdError;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzecn extends AdListener {
    final /* synthetic */ zzect zza;

    zzecn(zzect zzectVar) {
        Objects.requireNonNull(zzectVar);
        this.zza = zzectVar;
    }

    @Override // com.google.android.gms.ads.AdListener
    public final void onAdFailedToLoad(LoadAdError loadAdError) {
        this.zza.zzg(zzect.zzm(loadAdError));
    }
}
