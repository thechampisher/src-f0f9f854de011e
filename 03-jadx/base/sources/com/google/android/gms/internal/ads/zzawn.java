package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzawn extends zzidd implements zziep {
    private static final zzawn zzh;
    private static volatile zziew zzi;
    private int zza;
    private String zzb = "";
    private String zzc = "";
    private String zzd = "";
    private String zze = "";
    private String zzf = "";
    private String zzg = "";

    static {
        zzawn zzawnVar = new zzawn();
        zzh = zzawnVar;
        zzidd.zzbu(zzawn.class, zzawnVar);
    }

    private zzawn() {
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zzh, "\u0004\u0006\u0000\u0001\u0001\u0006\u0006\u0000\u0000\u0000\u0001ဈ\u0000\u0002ဈ\u0001\u0003ဈ\u0002\u0004ဈ\u0003\u0005ဈ\u0004\u0006ဈ\u0005", new Object[]{"zza", "zzb", "zzc", "zzd", "zze", "zzf", "zzg"});
        }
        if (iOrdinal == 3) {
            return new zzawn();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzawm(bArr);
        }
        if (iOrdinal == 5) {
            return zzh;
        }
        if (iOrdinal != 6) {
            throw null;
        }
        zziew zziewVar = zzi;
        if (zziewVar != null) {
            return zziewVar;
        }
        synchronized (zzawn.class) {
            zzicyVar = zzi;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzh);
                zzi = zzicyVar;
            }
        }
        return zzicyVar;
    }
}
