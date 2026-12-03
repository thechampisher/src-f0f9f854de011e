package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzfpg implements zzhas {
    final /* synthetic */ zzfpj zza;
    final /* synthetic */ zzfoz zzb;

    zzfpg(zzfpj zzfpjVar, zzfoz zzfozVar) {
        this.zza = zzfpjVar;
        this.zzb = zzfozVar;
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final void zza(Throwable th) {
        zzfoz zzfozVar = this.zzb;
        zzfozVar.zzj(th);
        zzfozVar.zzd(false);
        this.zza.zza(zzfozVar);
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final void zzb(Object obj) {
    }
}
