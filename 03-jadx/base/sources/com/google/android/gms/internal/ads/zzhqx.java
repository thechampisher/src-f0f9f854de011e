package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhqx extends zzidd implements zziep {
    private static final zzhqx zze;
    private static volatile zziew zzf;
    private int zza;
    private int zzb;
    private zzhqz zzc;
    private zzibz zzd = zzibz.zza;

    static {
        zzhqx zzhqxVar = new zzhqx();
        zze = zzhqxVar;
        zzidd.zzbu(zzhqx.class, zzhqxVar);
    }

    private zzhqx() {
    }

    public static zzhqx zzd(zzibz zzibzVar, zzicn zzicnVar) throws zzids {
        return (zzhqx) zzidd.zzbT(zze, zzibzVar, zzicnVar);
    }

    public static zzhqw zze() {
        return (zzhqw) zze.zzbn();
    }

    public static zziew zzg() {
        return zze.zzbd();
    }

    public final int zza() {
        return this.zzb;
    }

    public final zzhqz zzb() {
        zzhqz zzhqzVar = this.zzc;
        return zzhqzVar == null ? zzhqz.zzh() : zzhqzVar;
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
            return new zzhqx();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzhqw(bArr);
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
        synchronized (zzhqx.class) {
            zzicyVar = zzf;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zze);
                zzf = zzicyVar;
            }
        }
        return zzicyVar;
    }

    final /* synthetic */ void zzh(zzhqz zzhqzVar) {
        zzhqzVar.getClass();
        this.zzc = zzhqzVar;
        this.zza |= 1;
    }

    final /* synthetic */ void zzi(zzibz zzibzVar) {
        zzibzVar.getClass();
        this.zzd = zzibzVar;
    }
}
