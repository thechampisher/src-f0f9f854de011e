package com.google.android.gms.internal.ads;

import java.util.Comparator;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final /* synthetic */ class zzabq implements Comparator {
    static final /* synthetic */ zzabq zza = new zzabq();

    private /* synthetic */ zzabq() {
    }

    @Override // java.util.Comparator
    public final /* synthetic */ int compare(Object obj, Object obj2) {
        return Float.compare(((zzabp) obj).zzc, ((zzabp) obj2).zzc);
    }
}
