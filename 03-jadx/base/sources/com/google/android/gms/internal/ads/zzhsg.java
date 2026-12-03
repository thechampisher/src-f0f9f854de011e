package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhsg extends zzidd implements zziep {
    private static final zzhsg zzd;
    private static volatile zziew zze;
    private int zza;
    private int zzb;
    private zzhsi zzc;

    static {
        zzhsg zzhsgVar = new zzhsg();
        zzd = zzhsgVar;
        zzidd.zzbu(zzhsg.class, zzhsgVar);
    }

    private zzhsg() {
    }

    public static zzhsg zzc(zzibz zzibzVar, zzicn zzicnVar) throws zzids {
        return (zzhsg) zzidd.zzbT(zzd, zzibzVar, zzicnVar);
    }

    public static zzhsf zzd() {
        return (zzhsf) zzd.zzbn();
    }

    public static zziew zze() {
        return zzd.zzbd();
    }

    public final int zza() {
        return this.zzb;
    }

    public final zzhsi zzb() {
        zzhsi zzhsiVar = this.zzc;
        return zzhsiVar == null ? zzhsi.zzd() : zzhsiVar;
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zzd, "\u0000\u0002\u0000\u0001\u0001\u0002\u0002\u0000\u0000\u0000\u0001\u000b\u0002ဉ\u0000", new Object[]{"zza", "zzb", "zzc"});
        }
        if (iOrdinal == 3) {
            return new zzhsg();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzhsf(bArr);
        }
        if (iOrdinal == 5) {
            return zzd;
        }
        if (iOrdinal != 6) {
            throw null;
        }
        zziew zziewVar = zze;
        if (zziewVar != null) {
            return zziewVar;
        }
        synchronized (zzhsg.class) {
            zzicyVar = zze;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzd);
                zze = zzicyVar;
            }
        }
        return zzicyVar;
    }

    final /* synthetic */ void zzg(zzhsi zzhsiVar) {
        zzhsiVar.getClass();
        this.zzc = zzhsiVar;
        this.zza |= 1;
    }
}
