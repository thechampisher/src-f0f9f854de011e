package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhsv extends zzidd implements zziep {
    private static final zzhsv zzj;
    private static volatile zziew zzk;
    private int zza;
    private int zzb;
    private zzhsx zzc;
    private zzibz zzd;
    private zzibz zze;
    private zzibz zzf;
    private zzibz zzg;
    private zzibz zzh;
    private zzibz zzi;

    static {
        zzhsv zzhsvVar = new zzhsv();
        zzj = zzhsvVar;
        zzidd.zzbu(zzhsv.class, zzhsvVar);
    }

    private zzhsv() {
        zzibz zzibzVar = zzibz.zza;
        this.zzd = zzibzVar;
        this.zze = zzibzVar;
        this.zzf = zzibzVar;
        this.zzg = zzibzVar;
        this.zzh = zzibzVar;
        this.zzi = zzibzVar;
    }

    public static zzhsv zzj(zzibz zzibzVar, zzicn zzicnVar) throws zzids {
        return (zzhsv) zzidd.zzbT(zzj, zzibzVar, zzicnVar);
    }

    public static zzhsu zzk() {
        return (zzhsu) zzj.zzbn();
    }

    public static zziew zzl() {
        return zzj.zzbd();
    }

    public final int zza() {
        return this.zzb;
    }

    public final zzhsx zzb() {
        zzhsx zzhsxVar = this.zzc;
        return zzhsxVar == null ? zzhsx.zzh() : zzhsxVar;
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
            return zzbv(zzj, "\u0000\b\u0000\u0001\u0001\b\b\u0000\u0000\u0000\u0001\u000b\u0002ဉ\u0000\u0003\n\u0004\n\u0005\n\u0006\n\u0007\n\b\n", new Object[]{"zza", "zzb", "zzc", "zzd", "zze", "zzf", "zzg", "zzh", "zzi"});
        }
        if (iOrdinal == 3) {
            return new zzhsv();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzhsu(bArr);
        }
        if (iOrdinal == 5) {
            return zzj;
        }
        if (iOrdinal != 6) {
            throw null;
        }
        zziew zziewVar = zzk;
        if (zziewVar != null) {
            return zziewVar;
        }
        synchronized (zzhsv.class) {
            zzicyVar = zzk;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzj);
                zzk = zzicyVar;
            }
        }
        return zzicyVar;
    }

    public final zzibz zze() {
        return this.zzf;
    }

    public final zzibz zzg() {
        return this.zzg;
    }

    public final zzibz zzh() {
        return this.zzh;
    }

    public final zzibz zzi() {
        return this.zzi;
    }

    final /* synthetic */ void zzm(int i) {
        this.zzb = 0;
    }

    final /* synthetic */ void zzn(zzhsx zzhsxVar) {
        zzhsxVar.getClass();
        this.zzc = zzhsxVar;
        this.zza |= 1;
    }

    final /* synthetic */ void zzo(zzibz zzibzVar) {
        zzibzVar.getClass();
        this.zzd = zzibzVar;
    }

    final /* synthetic */ void zzp(zzibz zzibzVar) {
        zzibzVar.getClass();
        this.zze = zzibzVar;
    }

    final /* synthetic */ void zzq(zzibz zzibzVar) {
        zzibzVar.getClass();
        this.zzf = zzibzVar;
    }

    final /* synthetic */ void zzr(zzibz zzibzVar) {
        zzibzVar.getClass();
        this.zzg = zzibzVar;
    }

    final /* synthetic */ void zzs(zzibz zzibzVar) {
        zzibzVar.getClass();
        this.zzh = zzibzVar;
    }

    final /* synthetic */ void zzt(zzibz zzibzVar) {
        zzibzVar.getClass();
        this.zzi = zzibzVar;
    }
}
