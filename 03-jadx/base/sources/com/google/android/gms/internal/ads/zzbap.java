package com.google.android.gms.internal.ads;

import android.app.Activity;
import android.app.Application;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzbap implements zzbaq {
    final /* synthetic */ Activity zza;

    zzbap(zzbar zzbarVar, Activity activity) {
        this.zza = activity;
        Objects.requireNonNull(zzbarVar);
    }

    @Override // com.google.android.gms.internal.ads.zzbaq
    public final void zza(Application.ActivityLifecycleCallbacks activityLifecycleCallbacks) {
        activityLifecycleCallbacks.onActivityDestroyed(this.zza);
    }
}
