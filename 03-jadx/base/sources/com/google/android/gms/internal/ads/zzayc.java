package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzayc extends zzidd implements zziep {
    private static final zzayc zzf;
    private static volatile zziew zzg;
    private int zza;
    private zzibz zzb;
    private zzibz zzc;
    private zzibz zzd;
    private zzibz zze;

    static {
        zzayc zzaycVar = new zzayc();
        zzf = zzaycVar;
        zzidd.zzbu(zzayc.class, zzaycVar);
    }

    private zzayc() {
        zzibz zzibzVar = zzibz.zza;
        this.zzb = zzibzVar;
        this.zzc = zzibzVar;
        this.zzd = zzibzVar;
        this.zze = zzibzVar;
    }

    public static zzayc zze(byte[] bArr, zzicn zzicnVar) throws zzids {
        return (zzayc) zzidd.zzbV(zzf, bArr, zzicnVar);
    }

    public static zzayb zzg() {
        return (zzayb) zzf.zzbn();
    }

    public final zzibz zza() {
        return this.zzb;
    }

    public final zzibz zzb() {
        return this.zzc;
    }

    public final zzibz zzc() {
        return this.zzd;
    }

    public final zzibz zzd() {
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
            return zzbv(zzf, "\u0001\u0004\u0000\u0001\u0001\u0004\u0004\u0000\u0000\u0000\u0001ည\u0000\u0002ည\u0001\u0003ည\u0002\u0004ည\u0003", new Object[]{"zza", "zzb", "zzc", "zzd", "zze"});
        }
        if (iOrdinal == 3) {
            return new zzayc();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzayb(bArr);
        }
        if (iOrdinal == 5) {
            return zzf;
        }
        if (iOrdinal != 6) {
            throw null;
        }
        zziew zziewVar = zzg;
        if (zziewVar != null) {
            return zziewVar;
        }
        synchronized (zzayc.class) {
            zzicyVar = zzg;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzf);
                zzg = zzicyVar;
            }
        }
        return zzicyVar;
    }

    final /* synthetic */ void zzh(zzibz zzibzVar) {
        zzibzVar.getClass();
        this.zza |= 1;
        this.zzb = zzibzVar;
    }

    final /* synthetic */ void zzi(zzibz zzibzVar) {
        zzibzVar.getClass();
        this.zza |= 2;
        this.zzc = zzibzVar;
    }

    final /* synthetic */ void zzj(zzibz zzibzVar) {
        zzibzVar.getClass();
        this.zza |= 4;
        this.zzd = zzibzVar;
    }

    final /* synthetic */ void zzk(zzibz zzibzVar) {
        zzibzVar.getClass();
        this.zza |= 8;
        this.zze = zzibzVar;
    }
}
