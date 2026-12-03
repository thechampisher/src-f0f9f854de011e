package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhpv extends zzidd implements zziep {
    private static final zzhpv zze;
    private static volatile zziew zzf;
    private int zza;
    private int zzb;
    private zzhpz zzc;
    private zzibz zzd = zzibz.zza;

    static {
        zzhpv zzhpvVar = new zzhpv();
        zze = zzhpvVar;
        zzidd.zzbu(zzhpv.class, zzhpvVar);
    }

    private zzhpv() {
    }

    public static zzhpu zzd() {
        return (zzhpu) zze.zzbn();
    }

    public static zzhpv zze() {
        return zze;
    }

    public final int zza() {
        return this.zzb;
    }

    public final zzhpz zzb() {
        zzhpz zzhpzVar = this.zzc;
        return zzhpzVar == null ? zzhpz.zzc() : zzhpzVar;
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
            return new zzhpv();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzhpu(bArr);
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
        synchronized (zzhpv.class) {
            zzicyVar = zzf;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zze);
                zzf = zzicyVar;
            }
        }
        return zzicyVar;
    }

    final /* synthetic */ void zzg(zzhpz zzhpzVar) {
        zzhpzVar.getClass();
        this.zzc = zzhpzVar;
        this.zza |= 1;
    }

    final /* synthetic */ void zzh(zzibz zzibzVar) {
        zzibzVar.getClass();
        this.zzd = zzibzVar;
    }
}
