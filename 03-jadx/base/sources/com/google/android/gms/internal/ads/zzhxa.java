package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final /* synthetic */ class zzhxa implements zzhkw {
    static final /* synthetic */ zzhxa zza = new zzhxa();

    private /* synthetic */ zzhxa() {
    }

    @Override // com.google.android.gms.internal.ads.zzhkw
    public final /* synthetic */ zzhmv zza(zzhco zzhcoVar, zzhdi zzhdiVar) {
        zzhum zzhumVar = (zzhum) zzhcoVar;
        return zzhmq.zza("type.googleapis.com/google.crypto.tink.Ed25519PublicKey", zzhxf.zzh(zzhumVar).zzaM(), zzhrq.ASYMMETRIC_PUBLIC, (zzhsn) zzhxf.zzj.zzb(zzhumVar.zzf().zzc()), zzhumVar.zzb());
    }
}
