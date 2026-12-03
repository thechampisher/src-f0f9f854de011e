package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhrg extends zzidd implements zziep {
    private static final zzhrg zzc;
    private static volatile zziew zzd;
    private int zza;
    private zzibz zzb = zzibz.zza;

    static {
        zzhrg zzhrgVar = new zzhrg();
        zzc = zzhrgVar;
        zzidd.zzbu(zzhrg.class, zzhrgVar);
    }

    private zzhrg() {
    }

    public static zzhrg zzc(zzibz zzibzVar, zzicn zzicnVar) throws zzids {
        return (zzhrg) zzidd.zzbT(zzc, zzibzVar, zzicnVar);
    }

    public static zzhrf zzd() {
        return (zzhrf) zzc.zzbn();
    }

    public static zzhrg zze() {
        return zzc;
    }

    public static zziew zzg() {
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
            return zzbv(zzc, "\u0000\u0002\u0000\u0000\u0001\u0002\u0002\u0000\u0000\u0000\u0001\u000b\u0002\n", new Object[]{"zza", "zzb"});
        }
        if (iOrdinal == 3) {
            return new zzhrg();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzhrf(bArr);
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
        synchronized (zzhrg.class) {
            zzicyVar = zzd;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzc);
                zzd = zzicyVar;
            }
        }
        return zzicyVar;
    }

    final /* synthetic */ void zzh(zzibz zzibzVar) {
        zzibzVar.getClass();
        this.zzb = zzibzVar;
    }
}
