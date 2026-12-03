package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhqz extends zzidd implements zziep {
    private static final zzhqz zzf;
    private static volatile zziew zzg;
    private int zza;
    private int zzb;
    private zzhqv zzc;
    private zzibz zzd;
    private zzibz zze;

    static {
        zzhqz zzhqzVar = new zzhqz();
        zzf = zzhqzVar;
        zzidd.zzbu(zzhqz.class, zzhqzVar);
    }

    private zzhqz() {
        zzibz zzibzVar = zzibz.zza;
        this.zzd = zzibzVar;
        this.zze = zzibzVar;
    }

    public static zzhqz zze(zzibz zzibzVar, zzicn zzicnVar) throws zzids {
        return (zzhqz) zzidd.zzbT(zzf, zzibzVar, zzicnVar);
    }

    public static zzhqy zzg() {
        return (zzhqy) zzf.zzbn();
    }

    public static zzhqz zzh() {
        return zzf;
    }

    public static zziew zzi() {
        return zzf.zzbd();
    }

    public final int zza() {
        return this.zzb;
    }

    public final zzhqv zzb() {
        zzhqv zzhqvVar = this.zzc;
        return zzhqvVar == null ? zzhqv.zzc() : zzhqvVar;
    }

    public final zzibz zzc() {
        return this.zzd;
    }

    public final zzibz zzd() {
        return this.zze;
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zzf, "\u0000\u0004\u0000\u0001\u0001\u0004\u0004\u0000\u0000\u0000\u0001\u000b\u0002ဉ\u0000\u0003\n\u0004\n", new Object[]{"zza", "zzb", "zzc", "zzd", "zze"});
        }
        if (iOrdinal == 3) {
            return new zzhqz();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzhqy(bArr);
        }
        if (iOrdinal == 5) {
            return zzf;
        }
        if (iOrdinal != 6) {
            throw null;
        }
        zziew zziewVar = zzg;
        if (zziewVar != null) {
            return zziewVar;
        }
        synchronized (zzhqz.class) {
            zzicyVar = zzg;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzf);
                zzg = zzicyVar;
            }
        }
        return zzicyVar;
    }

    final /* synthetic */ void zzj(zzhqv zzhqvVar) {
        zzhqvVar.getClass();
        this.zzc = zzhqvVar;
        this.zza |= 1;
    }

    final /* synthetic */ void zzk(zzibz zzibzVar) {
        zzibzVar.getClass();
        this.zzd = zzibzVar;
    }

    final /* synthetic */ void zzl(zzibz zzibzVar) {
        zzibzVar.getClass();
        this.zze = zzibzVar;
    }
}
