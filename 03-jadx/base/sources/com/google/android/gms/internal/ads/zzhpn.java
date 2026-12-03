package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhpn extends zzidd implements zziep {
    private static final zzhpn zzd;
    private static volatile zziew zze;
    private int zza;
    private int zzb;
    private zzhpp zzc;

    static {
        zzhpn zzhpnVar = new zzhpn();
        zzd = zzhpnVar;
        zzidd.zzbu(zzhpn.class, zzhpnVar);
    }

    private zzhpn() {
    }

    public static zzhpn zzc(zzibz zzibzVar, zzicn zzicnVar) throws zzids {
        return (zzhpn) zzidd.zzbT(zzd, zzibzVar, zzicnVar);
    }

    public static zzhpm zzd() {
        return (zzhpm) zzd.zzbn();
    }

    public final int zza() {
        return this.zzb;
    }

    public final zzhpp zzb() {
        zzhpp zzhppVar = this.zzc;
        return zzhppVar == null ? zzhpp.zzc() : zzhppVar;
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
            return new zzhpn();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzhpm(bArr);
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
        synchronized (zzhpn.class) {
            zzicyVar = zze;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzd);
                zze = zzicyVar;
            }
        }
        return zzicyVar;
    }

    final /* synthetic */ void zze(int i) {
        this.zzb = i;
    }

    final /* synthetic */ void zzg(zzhpp zzhppVar) {
        zzhppVar.getClass();
        this.zzc = zzhppVar;
        this.zza |= 1;
    }
}
