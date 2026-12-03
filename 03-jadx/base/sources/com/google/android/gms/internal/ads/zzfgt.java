package com.google.android.gms.internal.ads;

import java.util.Objects;
import org.checkerframework.checker.nullness.compatqual.NullableDecl;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzfgt implements zzgsa {
    final /* synthetic */ zzfgx zza;

    zzfgt(zzfgx zzfgxVar) {
        Objects.requireNonNull(zzfgxVar);
        this.zza = zzfgxVar;
    }

    @Override // com.google.android.gms.internal.ads.zzgsa
    @NullableDecl
    public final /* bridge */ /* synthetic */ Object apply(@NullableDecl Object obj) {
        int i = com.google.android.gms.ads.internal.util.zze.zza;
        com.google.android.gms.ads.internal.util.client.zzo.zzg("", (zzefw) obj);
        com.google.android.gms.ads.internal.util.zze.zza("Failed to get a cache key, reverting to legacy flow.");
        zzfgx zzfgxVar = this.zza;
        zzfgxVar.zzd(new zzfgv(null, zzfgxVar.zzb(), null));
        return zzfgxVar.zzc();
    }
}
