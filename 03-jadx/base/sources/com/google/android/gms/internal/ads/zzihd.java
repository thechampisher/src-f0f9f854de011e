package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzihd extends zzidd implements zziep {
    private static final zzihd zze;
    private static volatile zziew zzf;
    private int zza;
    private int zzb;
    private long zzc;
    private zzibz zzd = zzibz.zza;

    static {
        zzihd zzihdVar = new zzihd();
        zze = zzihdVar;
        zzidd.zzbu(zzihd.class, zzihdVar);
    }

    private zzihd() {
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zze, "\u0001\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0000\u0000\u0001᠌\u0000\u0002ဂ\u0001\u0003ည\u0002", new Object[]{"zza", "zzb", zzihc.zza, "zzc", "zzd"});
        }
        if (iOrdinal == 3) {
            return new zzihd();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzihb(bArr);
        }
        if (iOrdinal == 5) {
            return zze;
        }
        if (iOrdinal != 6) {
            throw null;
        }
        zziew zziewVar = zzf;
        if (zziewVar != null) {
            return zziewVar;
        }
        synchronized (zzihd.class) {
            zzicyVar = zzf;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zze);
                zzf = zzicyVar;
            }
        }
        return zzicyVar;
    }
}
