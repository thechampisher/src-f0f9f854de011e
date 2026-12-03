package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhst extends zzidd implements zziep {
    private static final zzhst zzb;
    private static volatile zziew zzc;
    private int zza;

    static {
        zzhst zzhstVar = new zzhst();
        zzb = zzhstVar;
        zzidd.zzbu(zzhst.class, zzhstVar);
    }

    private zzhst() {
    }

    public static zzhss zzb() {
        return (zzhss) zzb.zzbn();
    }

    public static zzhst zzc() {
        return zzb;
    }

    public final zzhri zza() {
        zzhri zzhriVarZzb = zzhri.zzb(this.zza);
        return zzhriVarZzb == null ? zzhri.UNRECOGNIZED : zzhriVarZzb;
    }

    final /* synthetic */ void zzd(zzhri zzhriVar) {
        this.zza = zzhriVar.zza();
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zzb, "\u0000\u0001\u0000\u0000\u0001\u0001\u0001\u0000\u0000\u0000\u0001\f", new Object[]{"zza"});
        }
        if (iOrdinal == 3) {
            return new zzhst();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzhss(bArr);
        }
        if (iOrdinal == 5) {
            return zzb;
        }
        if (iOrdinal != 6) {
            throw null;
        }
        zziew zziewVar = zzc;
        if (zziewVar != null) {
            return zziewVar;
        }
        synchronized (zzhst.class) {
            zzicyVar = zzc;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzb);
                zzc = zzicyVar;
            }
        }
        return zzicyVar;
    }
}
