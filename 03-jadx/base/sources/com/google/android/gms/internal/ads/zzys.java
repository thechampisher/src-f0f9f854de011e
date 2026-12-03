package com.google.android.gms.internal.ads;

import java.io.IOException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzys implements zzyl {
    private final zzyl zza;
    private final long zzb;

    public zzys(zzyl zzylVar, long j) {
        this.zza = zzylVar;
        this.zzb = j;
    }

    public final zzyl zza() {
        return this.zza;
    }

    @Override // com.google.android.gms.internal.ads.zzyl
    public final boolean zzb() {
        return this.zza.zzb();
    }

    @Override // com.google.android.gms.internal.ads.zzyl
    public final void zzc() throws IOException {
        this.zza.zzc();
    }

    @Override // com.google.android.gms.internal.ads.zzyl
    public final int zzd(zzlp zzlpVar, zzio zzioVar, int i) {
        int iZzd = this.zza.zzd(zzlpVar, zzioVar, i);
        if (iZzd != -4) {
            return iZzd;
        }
        zzioVar.zze += this.zzb;
        return -4;
    }

    @Override // com.google.android.gms.internal.ads.zzyl
    public final int zze(long j) {
        return this.zza.zze(j - this.zzb);
    }
}
