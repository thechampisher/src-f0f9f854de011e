package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final /* synthetic */ class zzhxu implements zzhkw {
    static final /* synthetic */ zzhxu zza = new zzhxu();

    private /* synthetic */ zzhxu() {
    }

    @Override // com.google.android.gms.internal.ads.zzhkw
    public final /* synthetic */ zzhmv zza(zzhco zzhcoVar, zzhdi zzhdiVar) {
        zzhwh zzhwhVar = (zzhwh) zzhcoVar;
        return zzhmq.zza("type.googleapis.com/google.crypto.tink.RsaSsaPssPublicKey", zzhxz.zzi(zzhwhVar).zzaM(), zzhrq.ASYMMETRIC_PUBLIC, (zzhsn) zzhxz.zzj.zzb(zzhwhVar.zzf().zze()), zzhwhVar.zzb());
    }
}
