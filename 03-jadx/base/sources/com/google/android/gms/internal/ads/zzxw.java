package com.google.android.gms.internal.ads;

import java.io.IOException;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzxw implements zzyl {
    final /* synthetic */ zzxz zza;
    private final int zzb;

    public zzxw(zzxz zzxzVar, int i) {
        Objects.requireNonNull(zzxzVar);
        this.zza = zzxzVar;
        this.zzb = i;
    }

    final /* synthetic */ int zza() {
        return this.zzb;
    }

    @Override // com.google.android.gms.internal.ads.zzyl
    public final boolean zzb() {
        return this.zza.zzp(this.zzb);
    }

    @Override // com.google.android.gms.internal.ads.zzyl
    public final void zzc() throws IOException {
        this.zza.zzq(this.zzb);
    }

    @Override // com.google.android.gms.internal.ads.zzyl
    public final int zzd(zzlp zzlpVar, zzio zzioVar, int i) {
        return this.zza.zzs(this.zzb, zzlpVar, zzioVar, i);
    }

    @Override // com.google.android.gms.internal.ads.zzyl
    public final int zze(long j) {
        return this.zza.zzt(this.zzb, j);
    }
}
