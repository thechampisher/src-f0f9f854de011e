package com.google.android.gms.internal.ads;

import android.app.Activity;
import android.app.Application;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzbeh implements zzbei {
    final /* synthetic */ Activity zza;

    zzbeh(zzbej zzbejVar, Activity activity) {
        this.zza = activity;
        Objects.requireNonNull(zzbejVar);
    }

    @Override // com.google.android.gms.internal.ads.zzbei
    public final void zza(Application.ActivityLifecycleCallbacks activityLifecycleCallbacks) {
        activityLifecycleCallbacks.onActivityDestroyed(this.zza);
    }
}
