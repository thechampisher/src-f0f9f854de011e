package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhsr extends zzidd implements zziep {
    private static final zzhsr zze;
    private static volatile zziew zzf;
    private int zza;
    private zzhst zzb;
    private int zzc;
    private zzibz zzd = zzibz.zza;

    static {
        zzhsr zzhsrVar = new zzhsr();
        zze = zzhsrVar;
        zzidd.zzbu(zzhsr.class, zzhsrVar);
    }

    private zzhsr() {
    }

    public static zzhsr zzd(zzibz zzibzVar, zzicn zzicnVar) throws zzids {
        return (zzhsr) zzidd.zzbT(zze, zzibzVar, zzicnVar);
    }

    public static zzhsq zze() {
        return (zzhsq) zze.zzbn();
    }

    public final zzhst zza() {
        zzhst zzhstVar = this.zzb;
        return zzhstVar == null ? zzhst.zzc() : zzhstVar;
    }

    public final int zzb() {
        return this.zzc;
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
            return zzbv(zze, "\u0000\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0000\u0000\u0001ဉ\u0000\u0002\u000b\u0003\n", new Object[]{"zza", "zzb", "zzc", "zzd"});
        }
        if (iOrdinal == 3) {
            return new zzhsr();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzhsq(bArr);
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
        synchronized (zzhsr.class) {
            zzicyVar = zzf;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zze);
                zzf = zzicyVar;
            }
        }
        return zzicyVar;
    }

    final /* synthetic */ void zzg(zzhst zzhstVar) {
        zzhstVar.getClass();
        this.zzb = zzhstVar;
        this.zza |= 1;
    }

    final /* synthetic */ void zzh(int i) {
        this.zzc = i;
    }

    final /* synthetic */ void zzi(zzibz zzibzVar) {
        zzibzVar.getClass();
        this.zzd = zzibzVar;
    }
}
