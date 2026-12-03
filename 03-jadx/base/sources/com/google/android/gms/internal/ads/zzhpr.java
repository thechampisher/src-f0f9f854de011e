package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhpr extends zzidd implements zziep {
    private static final zzhpr zze;
    private static volatile zziew zzf;
    private int zza;
    private int zzb;
    private zzhpv zzc;
    private zzhrk zzd;

    static {
        zzhpr zzhprVar = new zzhpr();
        zze = zzhprVar;
        zzidd.zzbu(zzhpr.class, zzhprVar);
    }

    private zzhpr() {
    }

    public static zzhpr zzd(zzibz zzibzVar, zzicn zzicnVar) throws zzids {
        return (zzhpr) zzidd.zzbT(zze, zzibzVar, zzicnVar);
    }

    public static zzhpq zze() {
        return (zzhpq) zze.zzbn();
    }

    public static zziew zzg() {
        return zze.zzbd();
    }

    public final int zza() {
        return this.zzb;
    }

    public final zzhpv zzb() {
        zzhpv zzhpvVar = this.zzc;
        return zzhpvVar == null ? zzhpv.zze() : zzhpvVar;
    }

    public final zzhrk zzc() {
        zzhrk zzhrkVar = this.zzd;
        return zzhrkVar == null ? zzhrk.zzg() : zzhrkVar;
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zze, "\u0000\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0000\u0000\u0001\u000b\u0002ဉ\u0000\u0003ဉ\u0001", new Object[]{"zza", "zzb", "zzc", "zzd"});
        }
        if (iOrdinal == 3) {
            return new zzhpr();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzhpq(bArr);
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
        synchronized (zzhpr.class) {
            zzicyVar = zzf;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zze);
                zzf = zzicyVar;
            }
        }
        return zzicyVar;
    }

    final /* synthetic */ void zzh(zzhpv zzhpvVar) {
        zzhpvVar.getClass();
        this.zzc = zzhpvVar;
        this.zza |= 1;
    }

    final /* synthetic */ void zzi(zzhrk zzhrkVar) {
        zzhrkVar.getClass();
        this.zzd = zzhrkVar;
        this.zza |= 2;
    }
}
