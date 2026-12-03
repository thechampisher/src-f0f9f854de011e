package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhqb extends zzidd implements zziep {
    private static final zzhqb zze;
    private static volatile zziew zzf;
    private int zza;
    private int zzb;
    private zzhqf zzc;
    private zzibz zzd = zzibz.zza;

    static {
        zzhqb zzhqbVar = new zzhqb();
        zze = zzhqbVar;
        zzidd.zzbu(zzhqb.class, zzhqbVar);
    }

    private zzhqb() {
    }

    public static zzhqb zzd(zzibz zzibzVar, zzicn zzicnVar) throws zzids {
        return (zzhqb) zzidd.zzbT(zze, zzibzVar, zzicnVar);
    }

    public static zzhqa zze() {
        return (zzhqa) zze.zzbn();
    }

    public static zziew zzg() {
        return zze.zzbd();
    }

    public final int zza() {
        return this.zzb;
    }

    public final zzhqf zzb() {
        zzhqf zzhqfVar = this.zzc;
        return zzhqfVar == null ? zzhqf.zzc() : zzhqfVar;
    }

    public final zzibz zzc() {
        return this.zzd;
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zze, "\u0000\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0000\u0000\u0001\u000b\u0002ဉ\u0000\u0003\n", new Object[]{"zza", "zzb", "zzc", "zzd"});
        }
        if (iOrdinal == 3) {
            return new zzhqb();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzhqa(bArr);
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
        synchronized (zzhqb.class) {
            zzicyVar = zzf;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zze);
                zzf = zzicyVar;
            }
        }
        return zzicyVar;
    }

    final /* synthetic */ void zzh(zzhqf zzhqfVar) {
        zzhqfVar.getClass();
        this.zzc = zzhqfVar;
        this.zza |= 1;
    }

    final /* synthetic */ void zzi(zzibz zzibzVar) {
        zzibzVar.getClass();
        this.zzd = zzibzVar;
    }
}
