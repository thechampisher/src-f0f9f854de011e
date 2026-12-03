package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzbcw extends zzidd implements zziep {
    private static final zzbcw zzc;
    private static volatile zziew zzd;
    private int zza;
    private zzbdc zzb;

    static {
        zzbcw zzbcwVar = new zzbcw();
        zzc = zzbcwVar;
        zzidd.zzbu(zzbcw.class, zzbcwVar);
    }

    private zzbcw() {
    }

    public static zzbcw zzb(byte[] bArr, zzicn zzicnVar) throws zzids {
        return (zzbcw) zzidd.zzbV(zzc, bArr, zzicnVar);
    }

    public final zzbdc zza() {
        zzbdc zzbdcVar = this.zzb;
        return zzbdcVar == null ? zzbdc.zze() : zzbdcVar;
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zzc, "\u0004\u0001\u0000\u0001\u0001\u0001\u0001\u0000\u0000\u0000\u0001ဉ\u0000", new Object[]{"zza", "zzb"});
        }
        if (iOrdinal == 3) {
            return new zzbcw();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzbcv(bArr);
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
        synchronized (zzbcw.class) {
            zzicyVar = zzd;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzc);
                zzd = zzicyVar;
            }
        }
        return zzicyVar;
    }
}
