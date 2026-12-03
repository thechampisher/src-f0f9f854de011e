package com.google.android.gms.internal.ads;

import android.view.View;
import java.util.Collections;
import java.util.Objects;
import java.util.Set;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzeqc extends zzcux {
    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    zzeqc(zzeqg zzeqgVar, View view, zzcjz zzcjzVar, zzcww zzcwwVar, zzfjl zzfjlVar) {
        super(view, null, zzcwwVar, zzfjlVar);
        Objects.requireNonNull(zzeqgVar);
    }

    @Override // com.google.android.gms.internal.ads.zzcux
    public final zzddi zze(Set set) {
        return new zzddi(Collections.EMPTY_SET);
    }
}
