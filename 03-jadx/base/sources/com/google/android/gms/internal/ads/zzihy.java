package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzihy extends zzidd implements zziep {
    private static final zzihy zze;
    private static volatile zziew zzf;
    private int zza;
    private zzibz zzb;
    private zzibz zzc;
    private zzibz zzd;

    static {
        zzihy zzihyVar = new zzihy();
        zze = zzihyVar;
        zzidd.zzbu(zzihy.class, zzihyVar);
    }

    private zzihy() {
        zzibz zzibzVar = zzibz.zza;
        this.zzb = zzibzVar;
        this.zzc = zzibzVar;
        this.zzd = zzibzVar;
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zze, "\u0001\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0000\u0000\u0001ည\u0000\u0002ည\u0001\u0003ည\u0002", new Object[]{"zza", "zzb", "zzc", "zzd"});
        }
        if (iOrdinal == 3) {
            return new zzihy();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzihx(bArr);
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
        synchronized (zzihy.class) {
            zzicyVar = zzf;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zze);
                zzf = zzicyVar;
            }
        }
        return zzicyVar;
    }
}
