package com.google.android.gms.internal.ads;

import java.util.Collections;
import java.util.Comparator;
import java.util.List;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final /* synthetic */ class zzzh implements Comparator {
    static final /* synthetic */ zzzh zza = new zzzh();

    private /* synthetic */ zzzh() {
    }

    @Override // java.util.Comparator
    public final /* synthetic */ int compare(Object obj, Object obj2) {
        return ((zzzg) Collections.max((List) obj)).compareTo((zzzg) Collections.max((List) obj2));
    }
}
