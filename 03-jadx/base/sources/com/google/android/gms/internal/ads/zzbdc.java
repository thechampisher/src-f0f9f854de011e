package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzbdc extends zzidd implements zziep {
    private static final zzbdc zzd;
    private static volatile zziew zze;
    private int zza;
    private zzbde zzb;
    private zzibz zzc = zzibz.zza;

    static {
        zzbdc zzbdcVar = new zzbdc();
        zzd = zzbdcVar;
        zzidd.zzbu(zzbdc.class, zzbdcVar);
    }

    private zzbdc() {
    }

    public static zzbdc zze() {
        return zzd;
    }

    public final boolean zza() {
        return (this.zza & 1) != 0;
    }

    public final zzbde zzb() {
        zzbde zzbdeVar = this.zzb;
        return zzbdeVar == null ? zzbde.zzd() : zzbdeVar;
    }

    public final boolean zzc() {
        return (this.zza & 2) != 0;
    }

    public final zzibz zzd() {
        return this.zzc;
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zzd, "\u0004\u0002\u0000\u0001\u0001\u0002\u0002\u0000\u0000\u0000\u0001ဉ\u0000\u0002ည\u0001", new Object[]{"zza", "zzb", "zzc"});
        }
        if (iOrdinal == 3) {
            return new zzbdc();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzbdb(bArr);
        }
        if (iOrdinal == 5) {
            return zzd;
        }
        if (iOrdinal != 6) {
            throw null;
        }
        zziew zziewVar = zze;
        if (zziewVar != null) {
            return zziewVar;
        }
        synchronized (zzbdc.class) {
            zzicyVar = zze;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzd);
                zze = zzicyVar;
            }
        }
        return zzicyVar;
    }
}
