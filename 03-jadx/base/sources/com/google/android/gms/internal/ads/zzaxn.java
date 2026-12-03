package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzaxn extends zzidd implements zziep {
    private static final zzaxn zzd;
    private static volatile zziew zze;
    private int zza;
    private int zzb;
    private long zzc = -1;

    static {
        zzaxn zzaxnVar = new zzaxn();
        zzd = zzaxnVar;
        zzidd.zzbu(zzaxn.class, zzaxnVar);
    }

    private zzaxn() {
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zzd, "\u0001\u0002\u0000\u0001\u0001\u0002\u0002\u0000\u0000\u0000\u0001᠌\u0000\u0002ဂ\u0001", new Object[]{"zza", "zzb", zzaxa.zza, "zzc"});
        }
        if (iOrdinal == 3) {
            return new zzaxn();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzaxm(bArr);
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
        synchronized (zzaxn.class) {
            zzicyVar = zze;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzd);
                zze = zzicyVar;
            }
        }
        return zzicyVar;
    }
}
