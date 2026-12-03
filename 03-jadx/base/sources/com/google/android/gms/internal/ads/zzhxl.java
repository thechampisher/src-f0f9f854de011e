package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final /* synthetic */ class zzhxl implements zzhkw {
    static final /* synthetic */ zzhxl zza = new zzhxl();

    private /* synthetic */ zzhxl() {
    }

    @Override // com.google.android.gms.internal.ads.zzhkw
    public final /* synthetic */ zzhmv zza(zzhco zzhcoVar, zzhdi zzhdiVar) {
        zzhvv zzhvvVar = (zzhvv) zzhcoVar;
        return zzhmq.zza("type.googleapis.com/google.crypto.tink.RsaSsaPkcs1PublicKey", zzhxq.zzi(zzhvvVar).zzaM(), zzhrq.ASYMMETRIC_PUBLIC, (zzhsn) zzhxq.zzj.zzb(zzhvvVar.zzf().zze()), zzhvvVar.zzb());
    }
}
