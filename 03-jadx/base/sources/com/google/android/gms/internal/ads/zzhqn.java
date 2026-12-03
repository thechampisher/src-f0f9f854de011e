package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhqn extends zzidd implements zziep {
    private static final zzhqn zzc;
    private static volatile zziew zzd;
    private int zza;
    private int zzb;

    static {
        zzhqn zzhqnVar = new zzhqn();
        zzc = zzhqnVar;
        zzidd.zzbu(zzhqn.class, zzhqnVar);
    }

    private zzhqn() {
    }

    public static zzhqn zzc(zzibz zzibzVar, zzicn zzicnVar) throws zzids {
        return (zzhqn) zzidd.zzbT(zzc, zzibzVar, zzicnVar);
    }

    public static zzhqm zzd() {
        return (zzhqm) zzc.zzbn();
    }

    public final int zza() {
        return this.zza;
    }

    public final int zzb() {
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
            return zzbv(zzc, "\u0000\u0002\u0000\u0000\u0001\u0002\u0002\u0000\u0000\u0000\u0001\u000b\u0002\u000b", new Object[]{"zzb", "zza"});
        }
        if (iOrdinal == 3) {
            return new zzhqn();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzhqm(bArr);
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
        synchronized (zzhqn.class) {
            zzicyVar = zzd;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzc);
                zzd = zzicyVar;
            }
        }
        return zzicyVar;
    }

    final /* synthetic */ void zze(int i) {
        this.zza = i;
    }
}
