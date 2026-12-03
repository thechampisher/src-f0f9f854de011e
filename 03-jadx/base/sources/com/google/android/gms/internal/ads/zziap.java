package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zziap extends zziat {
    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    zziap(zziaq zziaqVar) {
        super(zziaqVar.zza);
        Objects.requireNonNull(zziaqVar);
    }

    @Override // java.util.Iterator
    public final /* synthetic */ Object next() {
        return zza();
    }
}
