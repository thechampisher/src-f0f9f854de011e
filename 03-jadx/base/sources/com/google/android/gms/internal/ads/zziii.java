package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
@Deprecated
public final class zziii extends zzidd implements zziep {
    private static final zziii zze;
    private static volatile zziew zzf;
    private int zza;
    private int zzb;
    private zziih zzc;
    private zziih zzd;

    static {
        zziii zziiiVar = new zziii();
        zze = zziiiVar;
        zzidd.zzbu(zziii.class, zziiiVar);
    }

    private zziii() {
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zze, "\u0001\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0000\u0000\u0001᠌\u0000\u0002ဉ\u0001\u0003ဉ\u0002", new Object[]{"zza", "zzb", zziif.zza, "zzc", "zzd"});
        }
        if (iOrdinal == 3) {
            return new zziii();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zziie(bArr);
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
        synchronized (zziii.class) {
            zzicyVar = zzf;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zze);
                zzf = zzicyVar;
            }
        }
        return zzicyVar;
    }
}
