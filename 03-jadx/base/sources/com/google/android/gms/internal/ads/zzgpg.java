package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgpg implements zzhas {
    final /* synthetic */ zzgpf zza;

    zzgpg(zzgph zzgphVar, zzgpf zzgpfVar) {
        this.zza = zzgpfVar;
        Objects.requireNonNull(zzgphVar);
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final void zza(Throwable th) {
        zzgpf zzgpfVar = this.zza;
        zzgpfVar.zzb(th);
        zzgpfVar.zzc();
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final void zzb(Object obj) {
        this.zza.zzc();
    }
}
