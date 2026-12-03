package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhre extends zzidd implements zziep {
    private static final zzhre zze;
    private static volatile zziew zzf;
    private int zza;
    private int zzb;
    private zzibz zzc = zzibz.zza;
    private zzhrg zzd;

    static {
        zzhre zzhreVar = new zzhre();
        zze = zzhreVar;
        zzidd.zzbu(zzhre.class, zzhreVar);
    }

    private zzhre() {
    }

    public static zzhre zzd(zzibz zzibzVar, zzicn zzicnVar) throws zzids {
        return (zzhre) zzidd.zzbT(zze, zzibzVar, zzicnVar);
    }

    public static zzhrd zze() {
        return (zzhrd) zze.zzbn();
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

    public final zzhrg zzc() {
        zzhrg zzhrgVar = this.zzd;
        return zzhrgVar == null ? zzhrg.zze() : zzhrgVar;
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
            return new zzhre();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzhrd(bArr);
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
        synchronized (zzhre.class) {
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

    final /* synthetic */ void zzi(zzhrg zzhrgVar) {
        zzhrgVar.getClass();
        this.zzd = zzhrgVar;
        this.zza |= 1;
    }
}
