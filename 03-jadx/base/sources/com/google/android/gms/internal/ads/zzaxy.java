package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzaxy extends zzidd implements zziep {
    private static final zzaxy zzm;
    private static volatile zziew zzn;
    private int zza;
    private long zzb;
    private int zzc;
    private boolean zzd;
    private long zzf;
    private boolean zzg;
    private long zzi;
    private long zzj;
    private long zzk;
    private zzaya zzl;
    private zzidl zze = zzbC();
    private zzidp zzh = zzbM();

    static {
        zzaxy zzaxyVar = new zzaxy();
        zzm = zzaxyVar;
        zzidd.zzbu(zzaxy.class, zzaxyVar);
    }

    private zzaxy() {
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zzm, "\u0001\u000b\u0000\u0001\u0001\u000b\u000b\u0000\u0002\u0000\u0001ဂ\u0000\u0002င\u0001\u0003ဇ\u0002\u0004\u0016\u0005ဃ\u0003\u0006ဇ\u0004\u0007\u001b\bဂ\u0005\tဂ\u0006\nဂ\u0007\u000bဉ\b", new Object[]{"zza", "zzb", "zzc", "zzd", "zze", "zzf", "zzg", "zzh", zzaye.class, "zzi", "zzj", "zzk", "zzl"});
        }
        if (iOrdinal == 3) {
            return new zzaxy();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzaxx(bArr);
        }
        if (iOrdinal == 5) {
            return zzm;
        }
        if (iOrdinal != 6) {
            throw null;
        }
        zziew zziewVar = zzn;
        if (zziewVar != null) {
            return zziewVar;
        }
        synchronized (zzaxy.class) {
            zzicyVar = zzn;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzm);
                zzn = zzicyVar;
            }
        }
        return zzicyVar;
    }
}
