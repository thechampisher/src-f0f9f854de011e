package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zziar extends zziat {
    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    zziar(zzias zziasVar) {
        super(zziasVar.zza);
        Objects.requireNonNull(zziasVar);
    }

    @Override // java.util.Iterator
    public final Object next() {
        return zza().zzf;
    }
}
