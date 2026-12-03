package com.google.android.gms.internal.ads;

import java.util.Collection;
import java.util.Collections;
import java.util.List;
import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
class zzgtl extends zzguc implements zzgwh {
    protected zzgtl(Map map) {
        super(map);
    }

    @Override // com.google.android.gms.internal.ads.zzguc
    final Collection zza(Collection collection) {
        return Collections.unmodifiableList((List) collection);
    }

    @Override // com.google.android.gms.internal.ads.zzguc
    final Collection zzb(Object obj, Collection collection) {
        return zzg(obj, (List) collection, null);
    }

    @Override // com.google.android.gms.internal.ads.zzguc
    /* bridge */ /* synthetic */ Collection zzc() {
        throw null;
    }
}
