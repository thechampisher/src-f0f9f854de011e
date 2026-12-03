package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzbag extends Exception {
    public zzbag(zzbah zzbahVar) {
        Objects.requireNonNull(zzbahVar);
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public zzbag(zzbah zzbahVar, Throwable th) {
        super(th);
        Objects.requireNonNull(zzbahVar);
    }
}
