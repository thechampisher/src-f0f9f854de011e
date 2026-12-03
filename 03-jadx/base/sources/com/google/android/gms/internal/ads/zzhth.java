package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhth extends zzidd implements zziep {
    private static final zzhth zze;
    private static volatile zziew zzf;
    private int zza;
    private int zzb;
    private zzhtl zzc;
    private zzibz zzd = zzibz.zza;

    static {
        zzhth zzhthVar = new zzhth();
        zze = zzhthVar;
        zzidd.zzbu(zzhth.class, zzhthVar);
    }

    private zzhth() {
    }

    public static zzhth zzd(zzibz zzibzVar, zzicn zzicnVar) throws zzids {
        return (zzhth) zzidd.zzbT(zze, zzibzVar, zzicnVar);
    }

    public static zzhtg zze() {
        return (zzhtg) zze.zzbn();
    }

    public final int zza() {
        return this.zzb;
    }

    public final zzhtl zzb() {
        zzhtl zzhtlVar = this.zzc;
        return zzhtlVar == null ? zzhtl.zzc() : zzhtlVar;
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
            return new zzhth();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzhtg(bArr);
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
        synchronized (zzhth.class) {
            zzicyVar = zzf;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zze);
                zzf = zzicyVar;
            }
        }
        return zzicyVar;
    }

    final /* synthetic */ void zzg(zzhtl zzhtlVar) {
        zzhtlVar.getClass();
        this.zzc = zzhtlVar;
        this.zza |= 1;
    }

    final /* synthetic */ void zzh(zzibz zzibzVar) {
        zzibzVar.getClass();
        this.zzd = zzibzVar;
    }
}
