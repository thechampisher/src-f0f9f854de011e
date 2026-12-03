package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzbdg extends zzidd implements zziep {
    private static final zzbdg zzg;
    private static volatile zziew zzh;
    private int zza;
    private String zzb = "";
    private String zzc = "";
    private long zzd;
    private long zze;
    private long zzf;

    static {
        zzbdg zzbdgVar = new zzbdg();
        zzg = zzbdgVar;
        zzidd.zzbu(zzbdg.class, zzbdgVar);
    }

    private zzbdg() {
    }

    public static zzbdg zzg(zzibz zzibzVar) throws zzids {
        return (zzbdg) zzidd.zzbS(zzg, zzibzVar);
    }

    public static zzbdg zzh(zzibz zzibzVar, zzicn zzicnVar) throws zzids {
        return (zzbdg) zzidd.zzbT(zzg, zzibzVar, zzicnVar);
    }

    public static zzbdf zzi() {
        return (zzbdf) zzg.zzbn();
    }

    public static zzbdg zzj() {
        return zzg;
    }

    public final String zza() {
        return this.zzb;
    }

    public final String zzb() {
        return this.zzc;
    }

    public final long zzc() {
        return this.zzd;
    }

    public final long zzd() {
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
            return zzbv(zzg, "\u0004\u0005\u0000\u0001\u0001\u0005\u0005\u0000\u0000\u0000\u0001ဈ\u0000\u0002ဈ\u0001\u0003ဃ\u0002\u0004ဃ\u0003\u0005ဃ\u0004", new Object[]{"zza", "zzb", "zzc", "zzd", "zze", "zzf"});
        }
        if (iOrdinal == 3) {
            return new zzbdg();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzbdf(bArr);
        }
        if (iOrdinal == 5) {
            return zzg;
        }
        if (iOrdinal != 6) {
            throw null;
        }
        zziew zziewVar = zzh;
        if (zziewVar != null) {
            return zziewVar;
        }
        synchronized (zzbdg.class) {
            zzicyVar = zzh;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzg);
                zzh = zzicyVar;
            }
        }
        return zzicyVar;
    }

    public final long zze() {
        return this.zzf;
    }

    final /* synthetic */ void zzk(String str) {
        str.getClass();
        this.zza |= 1;
        this.zzb = str;
    }

    final /* synthetic */ void zzl(String str) {
        str.getClass();
        this.zza |= 2;
        this.zzc = str;
    }

    final /* synthetic */ void zzm(long j) {
        this.zza |= 4;
        this.zzd = j;
    }

    final /* synthetic */ void zzn(long j) {
        this.zza |= 8;
        this.zze = j;
    }

    final /* synthetic */ void zzo(long j) {
        this.zza |= 16;
        this.zzf = j;
    }
}
