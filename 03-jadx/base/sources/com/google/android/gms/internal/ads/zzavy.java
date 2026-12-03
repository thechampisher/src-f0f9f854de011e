package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzavy extends zzidd implements zziep {
    private static final zzavy zzj;
    private static volatile zziew zzk;
    private int zza;
    private int zzb;
    private boolean zze;
    private zzawp zzg;
    private zzawv zzh;
    private boolean zzi;
    private boolean zzc = true;
    private String zzd = "unknown_host";
    private boolean zzf = true;

    static {
        zzavy zzavyVar = new zzavy();
        zzj = zzavyVar;
        zzidd.zzbu(zzavy.class, zzavyVar);
    }

    private zzavy() {
    }

    public static zzavx zze() {
        return (zzavx) zzj.zzbn();
    }

    public final String zza() {
        return this.zzd;
    }

    @Deprecated
    public final boolean zzb() {
        return this.zze;
    }

    public final zzawp zzc() {
        zzawp zzawpVar = this.zzg;
        return zzawpVar == null ? zzawp.zzd() : zzawpVar;
    }

    public final zzawv zzd() {
        zzawv zzawvVar = this.zzh;
        return zzawvVar == null ? zzawv.zza() : zzawvVar;
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zzj, "\u0004\b\u0000\u0001\u0001\b\b\u0000\u0000\u0000\u0001᠌\u0000\u0002ဇ\u0001\u0003ဈ\u0002\u0004ဇ\u0003\u0005ဇ\u0004\u0006ဉ\u0005\u0007ဉ\u0006\bဇ\u0007", new Object[]{"zza", "zzb", zzawb.zza, "zzc", "zzd", "zze", "zzf", "zzg", "zzh", "zzi"});
        }
        if (iOrdinal == 3) {
            return new zzavy();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzavx(bArr);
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
        synchronized (zzavy.class) {
            zzicyVar = zzk;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzj);
                zzk = zzicyVar;
            }
        }
        return zzicyVar;
    }

    final /* synthetic */ void zzg(String str) {
        str.getClass();
        this.zza |= 4;
        this.zzd = str;
    }

    final /* synthetic */ void zzh(boolean z) {
        this.zza |= 8;
        this.zze = z;
    }
}
