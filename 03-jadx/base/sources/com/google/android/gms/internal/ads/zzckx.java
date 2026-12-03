package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzckx implements Runnable {
    final /* synthetic */ zzclc zza;

    zzckx(zzclc zzclcVar) {
        Objects.requireNonNull(zzclcVar);
        this.zza = zzclcVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        super/*android.webkit.WebView*/.destroy();
    }
}
