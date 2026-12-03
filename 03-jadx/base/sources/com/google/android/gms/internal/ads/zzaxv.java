package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzaxv extends zzidd implements zziep {
    private static final zzaxv zzj;
    private static volatile zziew zzk;
    private int zza;
    private long zzb = -1;
    private long zzc = -1;
    private long zzd = -1;
    private long zze = -1;
    private long zzf = -1;
    private long zzg = -1;
    private long zzh = -1;
    private long zzi = -1;

    static {
        zzaxv zzaxvVar = new zzaxv();
        zzj = zzaxvVar;
        zzidd.zzbu(zzaxv.class, zzaxvVar);
    }

    private zzaxv() {
    }

    public static zzaxu zza() {
        return (zzaxu) zzj.zzbn();
    }

    final /* synthetic */ void zzb(long j) {
        this.zza |= 1;
        this.zzb = j;
    }

    final /* synthetic */ void zzc(long j) {
        this.zza |= 4;
        this.zzd = j;
    }

    final /* synthetic */ void zzd(long j) {
        this.zza |= 8;
        this.zze = j;
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zzj, "\u0001\b\u0000\u0001\u0001\b\b\u0000\u0000\u0000\u0001ဂ\u0000\u0002ဂ\u0001\u0003ဂ\u0002\u0004ဂ\u0003\u0005ဂ\u0004\u0006ဂ\u0005\u0007ဂ\u0006\bဂ\u0007", new Object[]{"zza", "zzb", "zzc", "zzd", "zze", "zzf", "zzg", "zzh", "zzi"});
        }
        if (iOrdinal == 3) {
            return new zzaxv();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzaxu(bArr);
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
        synchronized (zzaxv.class) {
            zzicyVar = zzk;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzj);
                zzk = zzicyVar;
            }
        }
        return zzicyVar;
    }

    final /* synthetic */ void zze(long j) {
        this.zza |= 16;
        this.zzf = j;
    }

    final /* synthetic */ void zzg(long j) {
        this.zza |= 32;
        this.zzg = j;
    }
}
