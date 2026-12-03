package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzcpb implements zzegv {
    private final zzefb zza;
    private final zzcoc zzb;

    zzcpb(zzcoc zzcocVar, zzcoz zzcozVar, zzefb zzefbVar) {
        this.zzb = zzcocVar;
        this.zza = zzefbVar;
    }

    @Override // com.google.android.gms.internal.ads.zzegv
    public final zzefc zza() {
        zzcoc zzcocVar = this.zzb;
        return zzefd.zza(zzcmx.zzd(zzcocVar.zzI()), zzcnn.zzd(zzcocVar.zzI()), this.zza, zzbzm.zza());
    }
}
