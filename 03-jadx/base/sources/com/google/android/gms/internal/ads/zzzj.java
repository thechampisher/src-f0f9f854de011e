package com.google.android.gms.internal.ads;

import java.util.Comparator;
import java.util.List;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final /* synthetic */ class zzzj implements Comparator {
    static final /* synthetic */ zzzj zza = new zzzj();

    private /* synthetic */ zzzj() {
    }

    @Override // java.util.Comparator
    public final /* synthetic */ int compare(Object obj, Object obj2) {
        return ((zzzz) ((List) obj).get(0)).compareTo((zzzz) ((List) obj2).get(0));
    }
}
