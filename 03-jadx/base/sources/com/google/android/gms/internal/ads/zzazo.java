package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzazo implements zzfxf {
    final /* synthetic */ zzfwh zza;

    zzazo(zzfwh zzfwhVar) {
        this.zza = zzfwhVar;
    }

    @Override // com.google.android.gms.internal.ads.zzfxf
    public final void zza(int i, long j) {
        this.zza.zzb(i, System.currentTimeMillis() - j);
    }

    @Override // com.google.android.gms.internal.ads.zzfxf
    public final void zzb(int i, long j, String str) {
        this.zza.zzf(i, System.currentTimeMillis() - j, str);
    }
}
