package com.google.android.gms.internal.ads;

import java.util.Objects;
import org.checkerframework.checker.nullness.compatqual.NullableDecl;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzfgu implements zzgsa {
    final /* synthetic */ zzfgx zza;

    zzfgu(zzfgx zzfgxVar) {
        Objects.requireNonNull(zzfgxVar);
        this.zza = zzfgxVar;
    }

    @Override // com.google.android.gms.internal.ads.zzgsa
    @NullableDecl
    public final /* bridge */ /* synthetic */ Object apply(@NullableDecl Object obj) {
        zzcai zzcaiVar = (zzcai) obj;
        zzfgv zzfgvVar = new zzfgv(zzcaiVar, new zzfme(zzcaiVar.zzj), null);
        zzfgx zzfgxVar = this.zza;
        zzfgxVar.zzd(zzfgvVar);
        return zzfgxVar.zzc();
    }
}
