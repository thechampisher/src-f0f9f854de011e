package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzfpf implements zzhas {
    final /* synthetic */ zzfpj zza;
    final /* synthetic */ zzfoz zzb;
    final /* synthetic */ boolean zzc;

    zzfpf(zzfpj zzfpjVar, zzfoz zzfozVar, boolean z) {
        this.zza = zzfpjVar;
        this.zzb = zzfozVar;
        this.zzc = z;
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final void zza(Throwable th) {
        zzfoz zzfozVar = this.zzb;
        if (zzfozVar.zzb()) {
            zzfpj zzfpjVar = this.zza;
            zzfozVar.zzj(th);
            zzfozVar.zzd(false);
            zzfpjVar.zza(zzfozVar);
            if (this.zzc) {
                zzfpjVar.zzh();
            }
        }
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final void zzb(Object obj) {
        zzfoz zzfozVar = this.zzb;
        zzfozVar.zzd(true);
        zzfpj zzfpjVar = this.zza;
        zzfpjVar.zza(zzfozVar);
        if (this.zzc) {
            zzfpjVar.zzh();
        }
    }
}
