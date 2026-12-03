package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhpl extends zzidd implements zziep {
    private static final zzhpl zze;
    private static volatile zziew zzf;
    private int zza;
    private int zzb;
    private zzibz zzc = zzibz.zza;
    private zzhpp zzd;

    static {
        zzhpl zzhplVar = new zzhpl();
        zze = zzhplVar;
        zzidd.zzbu(zzhpl.class, zzhplVar);
    }

    private zzhpl() {
    }

    public static zzhpl zzd(zzibz zzibzVar, zzicn zzicnVar) throws zzids {
        return (zzhpl) zzidd.zzbT(zze, zzibzVar, zzicnVar);
    }

    public static zzhpk zze() {
        return (zzhpk) zze.zzbn();
    }

    public static zziew zzg() {
        return zze.zzbd();
    }

    public final int zza() {
        return this.zzb;
    }

    public final zzibz zzb() {
        return this.zzc;
    }

    public final zzhpp zzc() {
        zzhpp zzhppVar = this.zzd;
        return zzhppVar == null ? zzhpp.zzc() : zzhppVar;
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zze, "\u0000\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0000\u0000\u0001\u000b\u0002\n\u0003ဉ\u0000", new Object[]{"zza", "zzb", "zzc", "zzd"});
        }
        if (iOrdinal == 3) {
            return new zzhpl();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzhpk(bArr);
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
        synchronized (zzhpl.class) {
            zzicyVar = zzf;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zze);
                zzf = zzicyVar;
            }
        }
        return zzicyVar;
    }

    final /* synthetic */ void zzh(zzibz zzibzVar) {
        zzibzVar.getClass();
        this.zzc = zzibzVar;
    }

    final /* synthetic */ void zzi(zzhpp zzhppVar) {
        zzhppVar.getClass();
        this.zzd = zzhppVar;
        this.zza |= 1;
    }
}
