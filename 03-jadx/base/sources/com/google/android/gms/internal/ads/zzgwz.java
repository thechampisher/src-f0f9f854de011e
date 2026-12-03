package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgwz extends zzgwy {
    final /* synthetic */ zzgxa zza;

    zzgwz(zzgxa zzgxaVar, int i) {
        Objects.requireNonNull(zzgxaVar);
        this.zza = zzgxaVar;
    }

    @Override // com.google.android.gms.internal.ads.zzgwy
    public final zzgwh zza() {
        return new zzgxc(this.zza.zza(), new zzgwx(2));
    }
}
