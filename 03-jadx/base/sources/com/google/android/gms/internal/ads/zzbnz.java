package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzbnz implements zzhas {
    final /* synthetic */ zzcjz zza;

    zzbnz(zzcjz zzcjzVar) {
        this.zza = zzcjzVar;
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final void zza(Throwable th) {
        com.google.android.gms.ads.internal.zzt.zzh().zzg(th, "DefaultGmsgHandlers.attributionReportingManager");
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final /* bridge */ /* synthetic */ void zzb(Object obj) {
        String str = (String) obj;
        zzcjz zzcjzVar = this.zza;
        new com.google.android.gms.ads.internal.util.zzbt(zzcjzVar.getContext(), zzcjzVar.zzs().afmaVersion, str, null, zzcjzVar.zzC() != null ? zzcjzVar.zzC().zzax : null).zzb();
    }
}
