package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zziks extends zzidd implements zziep {
    private static final zziks zzj;
    private static volatile zziew zzk;
    private int zza;
    private zzikb zzh;
    private String zzb = "";
    private String zzc = "";
    private zzidp zzd = zzbM();
    private zzidp zze = zzbM();
    private zzidp zzf = zzbM();
    private int zzg = -1;
    private String zzi = "";

    static {
        zziks zziksVar = new zziks();
        zzj = zziksVar;
        zzidd.zzbu(zziks.class, zziksVar);
    }

    private zziks() {
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zzj, "\u0001\b\u0000\u0001\u0001\n\b\u0000\u0003\u0000\u0001ဈ\u0001\u0002\u001b\u0003\u001b\u0004င\u0002\u0005ဈ\u0000\b\u001b\tဈ\u0004\nဉ\u0003", new Object[]{"zza", "zzc", "zzd", zzikf.class, "zze", zzikm.class, "zzg", "zzb", "zzf", zzikz.class, "zzi", "zzh"});
        }
        if (iOrdinal == 3) {
            return new zziks();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzikr(bArr);
        }
        if (iOrdinal == 5) {
            return zzj;
        }
        if (iOrdinal != 6) {
            throw null;
        }
        zziew zziewVar = zzk;
        if (zziewVar != null) {
            return zziewVar;
        }
        synchronized (zziks.class) {
            zzicyVar = zzk;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzj);
                zzk = zzicyVar;
            }
        }
        return zzicyVar;
    }
}
