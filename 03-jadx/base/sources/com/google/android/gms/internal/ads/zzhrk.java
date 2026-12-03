package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhrk extends zzidd implements zziep {
    private static final zzhrk zze;
    private static volatile zziew zzf;
    private int zza;
    private int zzb;
    private zzhro zzc;
    private zzibz zzd = zzibz.zza;

    static {
        zzhrk zzhrkVar = new zzhrk();
        zze = zzhrkVar;
        zzidd.zzbu(zzhrk.class, zzhrkVar);
    }

    private zzhrk() {
    }

    public static zzhrk zzd(zzibz zzibzVar, zzicn zzicnVar) throws zzids {
        return (zzhrk) zzidd.zzbT(zze, zzibzVar, zzicnVar);
    }

    public static zzhrj zze() {
        return (zzhrj) zze.zzbn();
    }

    public static zzhrk zzg() {
        return zze;
    }

    public static zziew zzh() {
        return zze.zzbd();
    }

    public final int zza() {
        return this.zzb;
    }

    public final zzhro zzb() {
        zzhro zzhroVar = this.zzc;
        return zzhroVar == null ? zzhro.zzd() : zzhroVar;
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
            return new zzhrk();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzhrj(bArr);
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
        synchronized (zzhrk.class) {
            zzicyVar = zzf;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zze);
                zzf = zzicyVar;
            }
        }
        return zzicyVar;
    }

    final /* synthetic */ void zzi(zzhro zzhroVar) {
        zzhroVar.getClass();
        this.zzc = zzhroVar;
        this.zza |= 1;
    }

    final /* synthetic */ void zzj(zzibz zzibzVar) {
        zzibzVar.getClass();
        this.zzd = zzibzVar;
    }
}
