package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzikx extends zzidd implements zziep {
    private static final zzikx zze;
    private static volatile zziew zzf;
    private int zza;
    private String zzb = "";
    private int zzc;
    private int zzd;

    static {
        zzikx zzikxVar = new zzikx();
        zze = zzikxVar;
        zzidd.zzbu(zzikx.class, zzikxVar);
    }

    private zzikx() {
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zze, "\u0001\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0000\u0000\u0001ဈ\u0000\u0002᠌\u0001\u0003င\u0002", new Object[]{"zza", "zzb", "zzc", zzila.zza, "zzd"});
        }
        if (iOrdinal == 3) {
            return new zzikx();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzikw(bArr);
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
        synchronized (zzikx.class) {
            zzicyVar = zzf;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zze);
                zzf = zzicyVar;
            }
        }
        return zzicyVar;
    }
}
