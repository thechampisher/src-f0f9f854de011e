package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhrz extends zzidd implements zziep {
    private static final zzhrz zzf;
    private static volatile zziew zzg;
    private int zza;
    private zzhrr zzb;
    private int zzc;
    private int zzd;
    private int zze;

    static {
        zzhrz zzhrzVar = new zzhrz();
        zzf = zzhrzVar;
        zzidd.zzbu(zzhrz.class, zzhrzVar);
    }

    private zzhrz() {
    }

    public static zzhry zze() {
        return (zzhry) zzf.zzbn();
    }

    public final boolean zza() {
        return (this.zza & 1) != 0;
    }

    public final zzhrr zzb() {
        zzhrr zzhrrVar = this.zzb;
        return zzhrrVar == null ? zzhrr.zze() : zzhrrVar;
    }

    public final int zzc() {
        return this.zzd;
    }

    public final zzhsn zzd() {
        zzhsn zzhsnVarZzb = zzhsn.zzb(this.zze);
        return zzhsnVarZzb == null ? zzhsn.UNRECOGNIZED : zzhsnVarZzb;
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zzf, "\u0000\u0004\u0000\u0001\u0001\u0004\u0004\u0000\u0000\u0000\u0001ဉ\u0000\u0002\f\u0003\u000b\u0004\f", new Object[]{"zza", "zzb", "zzc", "zzd", "zze"});
        }
        if (iOrdinal == 3) {
            return new zzhrz();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzhry(bArr);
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
        synchronized (zzhrz.class) {
            zzicyVar = zzg;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzf);
                zzg = zzicyVar;
            }
        }
        return zzicyVar;
    }

    final /* synthetic */ void zzg(zzhrr zzhrrVar) {
        zzhrrVar.getClass();
        this.zzb = zzhrrVar;
        this.zza |= 1;
    }

    final /* synthetic */ void zzh(int i) {
        this.zzd = i;
    }

    final /* synthetic */ void zzi(zzhsn zzhsnVar) {
        this.zze = zzhsnVar.zza();
    }

    public final int zzk() {
        int i = this.zzc;
        int i2 = 2;
        if (i != 0) {
            if (i == 1) {
                i2 = 3;
            } else if (i != 2) {
                i2 = i != 3 ? 0 : 5;
            } else {
                i2 = 4;
            }
        }
        if (i2 == 0) {
            return 1;
        }
        return i2;
    }

    final /* synthetic */ void zzl(int i) {
        this.zzc = zzhrs.zza(i);
    }
}
