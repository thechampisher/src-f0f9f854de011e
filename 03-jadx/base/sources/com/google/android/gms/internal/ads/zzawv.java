package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzawv extends zzidd implements zziep {
    private static final zzawv zzg;
    private static volatile zziew zzh;
    private int zza;
    private boolean zzc;
    private boolean zzd;
    private long zzb = 100;
    private long zze = 300;
    private long zzf = 1000;

    static {
        zzawv zzawvVar = new zzawv();
        zzg = zzawvVar;
        zzidd.zzbu(zzawv.class, zzawvVar);
    }

    private zzawv() {
    }

    public static zzawv zza() {
        return zzg;
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zzg, "\u0004\u0005\u0000\u0001\u0001\u0005\u0005\u0000\u0000\u0000\u0001ဂ\u0000\u0002ဇ\u0001\u0003ဇ\u0002\u0004ဂ\u0003\u0005ဂ\u0004", new Object[]{"zza", "zzb", "zzc", "zzd", "zze", "zzf"});
        }
        if (iOrdinal == 3) {
            return new zzawv();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzawu(bArr);
        }
        if (iOrdinal == 5) {
            return zzg;
        }
        if (iOrdinal != 6) {
            throw null;
        }
        zziew zziewVar = zzh;
        if (zziewVar != null) {
            return zziewVar;
        }
        synchronized (zzawv.class) {
            zzicyVar = zzh;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzg);
                zzh = zzicyVar;
            }
        }
        return zzicyVar;
    }
}
