package com.google.android.gms.internal.ads;

import java.util.Comparator;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final /* synthetic */ class zzaop implements Comparator {
    static final /* synthetic */ zzaop zza = new zzaop();

    private /* synthetic */ zzaop() {
    }

    @Override // java.util.Comparator
    public final /* synthetic */ int compare(Object obj, Object obj2) {
        return Long.compare(((zzaog) obj).zzb, ((zzaog) obj2).zzb);
    }
}
