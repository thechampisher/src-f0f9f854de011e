package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgex implements zzhad {
    final /* synthetic */ zzgfc zza;

    zzgex(zzgfc zzgfcVar) {
        Objects.requireNonNull(zzgfcVar);
        this.zza = zzgfcVar;
    }

    @Override // com.google.android.gms.internal.ads.zzhad
    public final /* bridge */ /* synthetic */ ListenableFuture zza(Object obj) throws Exception {
        zzgev zzgevVar = (zzgev) obj;
        if (zzgevVar != null) {
            return zzhav.zza(zzgevVar);
        }
        zzgfc zzgfcVar = this.zza;
        zzgfcVar.zza().zzb(51);
        return zzgfcVar.zzd(zzgfcVar.zze());
    }
}
