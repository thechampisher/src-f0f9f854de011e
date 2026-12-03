package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzief implements zzifh {
    private static final zziem zzb = new zzied();
    private final zziem zza;

    public zzief() {
        zziem zziemVar = zzb;
        int i = zzibm.zza;
        zziee zzieeVar = new zziee(zzicw.zza(), zziemVar);
        byte[] bArr = zzidq.zzb;
        this.zza = zzieeVar;
    }

    @Override // com.google.android.gms.internal.ads.zzifh
    public final zzifg zza(Class cls) {
        int i = zzifi.zza;
        if (!zzidd.class.isAssignableFrom(cls)) {
            int i2 = zzibm.zza;
        }
        zziel zzielVarZzc = this.zza.zzc(cls);
        if (zzielVarZzc.zza()) {
            int i3 = zzibm.zza;
            return zzies.zzh(zzifi.zzF(), zzicq.zza(), zzielVarZzc.zzb());
        }
        int i4 = zzibm.zza;
        return zzier.zzm(cls, zzielVarZzc, zziev.zza(), zzieb.zza(), zzifi.zzF(), zzielVarZzc.zzc() + (-1) != 1 ? zzicq.zza() : null, zziek.zza());
    }
}
