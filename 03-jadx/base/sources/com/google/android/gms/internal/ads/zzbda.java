package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzbda extends zzidd implements zziep {
    private static final zzbda zze;
    private static volatile zziew zzf;
    private int zza;
    private zzbdg zzb;
    private zzibz zzc;
    private zzibz zzd;

    static {
        zzbda zzbdaVar = new zzbda();
        zze = zzbdaVar;
        zzidd.zzbu(zzbda.class, zzbdaVar);
    }

    private zzbda() {
        zzibz zzibzVar = zzibz.zza;
        this.zzc = zzibzVar;
        this.zzd = zzibzVar;
    }

    public static zzbda zzd(zzibz zzibzVar, zzicn zzicnVar) throws zzids {
        return (zzbda) zzidd.zzbT(zze, zzibzVar, zzicnVar);
    }

    public static zzbda zze(byte[] bArr, zzicn zzicnVar) throws zzids {
        return (zzbda) zzidd.zzbV(zze, bArr, zzicnVar);
    }

    public final zzbdg zza() {
        zzbdg zzbdgVar = this.zzb;
        return zzbdgVar == null ? zzbdg.zzj() : zzbdgVar;
    }

    public final zzibz zzb() {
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
            return zzbv(zze, "\u0004\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0000\u0000\u0001ဉ\u0000\u0002ည\u0001\u0003ည\u0002", new Object[]{"zza", "zzb", "zzc", "zzd"});
        }
        if (iOrdinal == 3) {
            return new zzbda();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzbcz(bArr);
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
        synchronized (zzbda.class) {
            zzicyVar = zzf;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zze);
                zzf = zzicyVar;
            }
        }
        return zzicyVar;
    }
}
