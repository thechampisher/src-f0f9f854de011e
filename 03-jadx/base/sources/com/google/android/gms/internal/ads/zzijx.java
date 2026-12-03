package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzijx extends zzidd implements zziep {
    private static final zzijx zzp;
    private static volatile zziew zzu;
    private int zza;
    private boolean zzh;
    private double zzi;
    private int zzk;
    private boolean zzl;
    private boolean zzm;
    private boolean zzn;
    private boolean zzo;
    private String zzb = "";
    private String zzc = "";
    private int zzd = 4;
    private zzidp zze = zzidd.zzbM();
    private String zzf = "";
    private String zzg = "";
    private zzidp zzj = zzbM();

    static {
        zzijx zzijxVar = new zzijx();
        zzp = zzijxVar;
        zzidd.zzbu(zzijx.class, zzijxVar);
    }

    private zzijx() {
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zzp, "\u0001\u000e\u0000\u0001\u0001\u000e\u000e\u0000\u0002\u0000\u0001ဈ\u0000\u0002᠌\u0002\u0003\u001a\u0004ဈ\u0003\u0005ဈ\u0004\u0006ဇ\u0005\u0007က\u0006\b\u001b\tဈ\u0001\n᠌\u0007\u000bဇ\b\fဇ\t\rဇ\n\u000eဇ\u000b", new Object[]{"zza", "zzb", "zzd", zzijw.zza, "zze", "zzf", "zzg", "zzh", "zzi", "zzj", zzijv.class, "zzc", "zzk", zzijt.zza, "zzl", "zzm", "zzn", "zzo"});
        }
        if (iOrdinal == 3) {
            return new zzijx();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzijs(bArr);
        }
        if (iOrdinal == 5) {
            return zzp;
        }
        if (iOrdinal != 6) {
            throw null;
        }
        zziew zziewVar = zzu;
        if (zziewVar != null) {
            return zziewVar;
        }
        synchronized (zzijx.class) {
            zzicyVar = zzu;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzp);
                zzu = zzicyVar;
            }
        }
        return zzicyVar;
    }
}
