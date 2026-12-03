package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzbcu extends zzidd implements zziep {
    private static final zzbcu zzh;
    private static volatile zziew zzi;
    private int zza;
    private long zzc;
    private long zzf;
    private zzibz zzb = zzibz.zza;
    private String zzd = "";
    private String zze = "";
    private String zzg = "";

    static {
        zzbcu zzbcuVar = new zzbcu();
        zzh = zzbcuVar;
        zzidd.zzbu(zzbcu.class, zzbcuVar);
    }

    private zzbcu() {
    }

    public static zzbct zza() {
        return (zzbct) zzh.zzbn();
    }

    final /* synthetic */ void zzb(zzibz zzibzVar) {
        zzibzVar.getClass();
        this.zza |= 1;
        this.zzb = zzibzVar;
    }

    final /* synthetic */ void zzc(long j) {
        this.zza |= 2;
        this.zzc = j;
    }

    final /* synthetic */ void zzd(String str) {
        str.getClass();
        this.zza |= 4;
        this.zzd = str;
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zzh, "\u0004\u0006\u0000\u0001\u0001\u0006\u0006\u0000\u0000\u0000\u0001ည\u0000\u0002ဂ\u0001\u0003ဈ\u0002\u0004ဈ\u0003\u0005ဂ\u0004\u0006ဈ\u0005", new Object[]{"zza", "zzb", "zzc", "zzd", "zze", "zzf", "zzg"});
        }
        if (iOrdinal == 3) {
            return new zzbcu();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzbct(bArr);
        }
        if (iOrdinal == 5) {
            return zzh;
        }
        if (iOrdinal != 6) {
            throw null;
        }
        zziew zziewVar = zzi;
        if (zziewVar != null) {
            return zziewVar;
        }
        synchronized (zzbcu.class) {
            zzicyVar = zzi;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzh);
                zzi = zzicyVar;
            }
        }
        return zzicyVar;
    }

    final /* synthetic */ void zze(String str) {
        str.getClass();
        this.zza |= 8;
        this.zze = str;
    }

    final /* synthetic */ void zzg(long j) {
        this.zza |= 16;
        this.zzf = j;
    }

    final /* synthetic */ void zzh(String str) {
        str.getClass();
        this.zza |= 32;
        this.zzg = str;
    }
}
