package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzbde extends zzidd implements zziep {
    private static final zzbde zzf;
    private static volatile zziew zzg;
    private int zza;
    private zzbdi zzb;
    private zzibz zzc = zzibz.zza;
    private long zzd;
    private long zze;

    static {
        zzbde zzbdeVar = new zzbde();
        zzf = zzbdeVar;
        zzidd.zzbu(zzbde.class, zzbdeVar);
    }

    private zzbde() {
    }

    public static zzbde zzd() {
        return zzf;
    }

    public final zzbdi zza() {
        zzbdi zzbdiVar = this.zzb;
        return zzbdiVar == null ? zzbdi.zzc() : zzbdiVar;
    }

    public final zzibz zzb() {
        return this.zzc;
    }

    public final long zzc() {
        return this.zze;
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zzf, "\u0004\u0004\u0000\u0001\u0001\u0004\u0004\u0000\u0000\u0000\u0001ဉ\u0000\u0002ည\u0001\u0003ဂ\u0002\u0004ဂ\u0003", new Object[]{"zza", "zzb", "zzc", "zzd", "zze"});
        }
        if (iOrdinal == 3) {
            return new zzbde();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzbdd(bArr);
        }
        if (iOrdinal == 5) {
            return zzf;
        }
        if (iOrdinal != 6) {
            throw null;
        }
        zziew zziewVar = zzg;
        if (zziewVar != null) {
            return zziewVar;
        }
        synchronized (zzbde.class) {
            zzicyVar = zzg;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzf);
                zzg = zzicyVar;
            }
        }
        return zzicyVar;
    }
}
