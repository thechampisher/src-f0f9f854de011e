package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzigt extends zzidd implements zziep {
    private static final zzigt zzc;
    private static volatile zziew zzd;
    private zzidl zza = zzbC();
    private zzidl zzb = zzbC();

    static {
        zzigt zzigtVar = new zzigt();
        zzc = zzigtVar;
        zzidd.zzbu(zzigt.class, zzigtVar);
    }

    private zzigt() {
    }

    public static zzigt zzc(byte[] bArr, zzicn zzicnVar) throws zzids {
        return (zzigt) zzidd.zzbV(zzc, bArr, zzicnVar);
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zzc, "\u0004\u0002\u0000\u0000\u0001\u0003\u0002\u0000\u0002\u0000\u0001\u0016\u0003\u0016", new Object[]{"zza", "zzb"});
        }
        if (iOrdinal == 3) {
            return new zzigt();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzigs(bArr);
        }
        if (iOrdinal == 5) {
            return zzc;
        }
        if (iOrdinal != 6) {
            throw null;
        }
        zziew zziewVar = zzd;
        if (zziewVar != null) {
            return zziewVar;
        }
        synchronized (zzigt.class) {
            zzicyVar = zzd;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzc);
                zzd = zzicyVar;
            }
        }
        return zzicyVar;
    }
}
