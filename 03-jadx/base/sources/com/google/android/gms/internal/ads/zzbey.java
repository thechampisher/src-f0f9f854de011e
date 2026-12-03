package com.google.android.gms.internal.ads;

import java.util.Comparator;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzbey implements Comparator {
    zzbey(zzbfa zzbfaVar) {
        Objects.requireNonNull(zzbfaVar);
    }

    @Override // java.util.Comparator
    public final /* bridge */ /* synthetic */ int compare(Object obj, Object obj2) {
        zzbfd zzbfdVar = (zzbfd) obj;
        zzbfd zzbfdVar2 = (zzbfd) obj2;
        int i = zzbfdVar.zzc - zzbfdVar2.zzc;
        return i != 0 ? i : Long.compare(zzbfdVar.zza, zzbfdVar2.zza);
    }
}
