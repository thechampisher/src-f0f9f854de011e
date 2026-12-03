package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhrr extends zzidd implements zziep {
    private static final zzhrr zzd;
    private static volatile zziew zze;
    private String zza = "";
    private zzibz zzb = zzibz.zza;
    private int zzc;

    static {
        zzhrr zzhrrVar = new zzhrr();
        zzd = zzhrrVar;
        zzidd.zzbu(zzhrr.class, zzhrrVar);
    }

    private zzhrr() {
    }

    public static zzhrp zzd() {
        return (zzhrp) zzd.zzbn();
    }

    public static zzhrr zze() {
        return zzd;
    }

    public final String zza() {
        return this.zza;
    }

    public final zzibz zzb() {
        return this.zzb;
    }

    public final zzhrq zzc() {
        zzhrq zzhrqVar;
        int i = this.zzc;
        if (i == 0) {
            zzhrqVar = zzhrq.UNKNOWN_KEYMATERIAL;
        } else if (i == 1) {
            zzhrqVar = zzhrq.SYMMETRIC;
        } else if (i == 2) {
            zzhrqVar = zzhrq.ASYMMETRIC_PRIVATE;
        } else if (i != 3) {
            zzhrqVar = i != 4 ? null : zzhrq.REMOTE;
        } else {
            zzhrqVar = zzhrq.ASYMMETRIC_PUBLIC;
        }
        return zzhrqVar == null ? zzhrq.UNRECOGNIZED : zzhrqVar;
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zzd, "\u0000\u0003\u0000\u0000\u0001\u0003\u0003\u0000\u0000\u0000\u0001Ȉ\u0002\n\u0003\f", new Object[]{"zza", "zzb", "zzc"});
        }
        if (iOrdinal == 3) {
            return new zzhrr();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzhrp(bArr);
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
        synchronized (zzhrr.class) {
            zzicyVar = zze;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzd);
                zze = zzicyVar;
            }
        }
        return zzicyVar;
    }

    final /* synthetic */ void zzg(String str) {
        str.getClass();
        this.zza = str;
    }

    final /* synthetic */ void zzh(zzibz zzibzVar) {
        zzibzVar.getClass();
        this.zzb = zzibzVar;
    }

    final /* synthetic */ void zzi(zzhrq zzhrqVar) {
        this.zzc = zzhrqVar.zza();
    }
}
