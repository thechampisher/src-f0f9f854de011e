package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhqr extends zzidd implements zziep {
    private static final zzhqr zza;
    private static volatile zziew zzb;

    static {
        zzhqr zzhqrVar = new zzhqr();
        zza = zzhqrVar;
        zzidd.zzbu(zzhqr.class, zzhqrVar);
    }

    private zzhqr() {
    }

    public static zzhqr zza(zzibz zzibzVar, zzicn zzicnVar) throws zzids {
        return (zzhqr) zzidd.zzbT(zza, zzibzVar, zzicnVar);
    }

    public static zzhqr zzb() {
        return zza;
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        byte[] bArr = null;
        if (iOrdinal == 2) {
            return zzbv(zza, "\u0000\u0000", null);
        }
        if (iOrdinal == 3) {
            return new zzhqr();
        }
        if (iOrdinal == 4) {
            return new zzhqq(bArr);
        }
        if (iOrdinal == 5) {
            return zza;
        }
        if (iOrdinal != 6) {
            throw null;
        }
        zziew zziewVar = zzb;
        if (zziewVar != null) {
            return zziewVar;
        }
        synchronized (zzhqr.class) {
            zzicyVar = zzb;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zza);
                zzb = zzicyVar;
            }
        }
        return zzicyVar;
    }
}
