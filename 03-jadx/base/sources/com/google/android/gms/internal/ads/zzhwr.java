package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final /* synthetic */ class zzhwr implements zzhkw {
    static final /* synthetic */ zzhwr zza = new zzhwr();

    private /* synthetic */ zzhwr() {
    }

    @Override // com.google.android.gms.internal.ads.zzhkw
    public final /* synthetic */ zzhmv zza(zzhco zzhcoVar, zzhdi zzhdiVar) {
        zzhtz zzhtzVar = (zzhtz) zzhcoVar;
        return zzhmq.zza("type.googleapis.com/google.crypto.tink.EcdsaPublicKey", zzhww.zzm(zzhtzVar).zzaM(), zzhrq.ASYMMETRIC_PUBLIC, zzhww.zzh(zzhtzVar.zzf().zzf()), zzhtzVar.zzb());
    }
}
