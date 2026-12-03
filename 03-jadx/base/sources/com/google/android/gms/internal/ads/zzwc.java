package com.google.android.gms.internal.ads;

import java.util.List;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzwc implements zzyn {
    private final zzyn zza;
    private final zzgvm zzb;

    public zzwc(zzyn zzynVar, List list) {
        this.zza = zzynVar;
        this.zzb = zzgvm.zzq(list);
    }

    public final zzgvm zza() {
        return this.zzb;
    }

    @Override // com.google.android.gms.internal.ads.zzyn
    public final void zzg(long j) {
        this.zza.zzg(j);
    }

    @Override // com.google.android.gms.internal.ads.zzyn
    public final long zzi() {
        return this.zza.zzi();
    }

    @Override // com.google.android.gms.internal.ads.zzyn
    public final long zzl() {
        return this.zza.zzl();
    }

    @Override // com.google.android.gms.internal.ads.zzyn
    public final boolean zzm(zzlt zzltVar) {
        return this.zza.zzm(zzltVar);
    }

    @Override // com.google.android.gms.internal.ads.zzyn
    public final boolean zzn() {
        return this.zza.zzn();
    }
}
