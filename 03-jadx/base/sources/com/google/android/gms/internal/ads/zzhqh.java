package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhqh extends zzidd implements zziep {
    private static final zzhqh zzc;
    private static volatile zziew zzd;
    private int zza;
    private zzibz zzb = zzibz.zza;

    static {
        zzhqh zzhqhVar = new zzhqh();
        zzc = zzhqhVar;
        zzidd.zzbu(zzhqh.class, zzhqhVar);
    }

    private zzhqh() {
    }

    public static zzhqh zzc(zzibz zzibzVar, zzicn zzicnVar) throws zzids {
        return (zzhqh) zzidd.zzbT(zzc, zzibzVar, zzicnVar);
    }

    public static zzhqg zzd() {
        return (zzhqg) zzc.zzbn();
    }

    public static zziew zze() {
        return zzc.zzbd();
    }

    public final int zza() {
        return this.zza;
    }

    public final zzibz zzb() {
        return this.zzb;
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zzc, "\u0000\u0002\u0000\u0000\u0001\u0003\u0002\u0000\u0000\u0000\u0001\u000b\u0003\n", new Object[]{"zza", "zzb"});
        }
        if (iOrdinal == 3) {
            return new zzhqh();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzhqg(bArr);
        }
        if (iOrdinal == 5) {
            return zzc;
        }
        if (iOrdinal != 6) {
            throw null;
        }
        zziew zziewVar = zzd;
        if (zziewVar != null) {
            return zziewVar;
        }
        synchronized (zzhqh.class) {
            zzicyVar = zzd;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzc);
                zzd = zzicyVar;
            }
        }
        return zzicyVar;
    }

    final /* synthetic */ void zzg(zzibz zzibzVar) {
        zzibzVar.getClass();
        this.zzb = zzibzVar;
    }
}
