package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzihz extends zzidd implements zziep {
    private static final zzihz zzh;
    private static volatile zziew zzi;
    private int zza;
    private zzihy zzb;
    private zzibz zzd;
    private zzibz zze;
    private int zzf;
    private byte zzg = 2;
    private zzidp zzc = zzbM();

    static {
        zzihz zzihzVar = new zzihz();
        zzh = zzihzVar;
        zzidd.zzbu(zzihz.class, zzihzVar);
    }

    private zzihz() {
        zzibz zzibzVar = zzibz.zza;
        this.zzd = zzibzVar;
        this.zze = zzibzVar;
    }

    public static zzihw zzc() {
        return (zzihw) zzh.zzbn();
    }

    final /* synthetic */ void zzd(zzihv zzihvVar) {
        zzihvVar.getClass();
        zzidp zzidpVar = this.zzc;
        if (!zzidpVar.zza()) {
            this.zzc = zzidd.zzbN(zzidpVar);
        }
        this.zzc.add(zzihvVar);
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        byte[] bArr = null;
        switch (zzidcVar) {
            case GET_MEMOIZED_IS_INITIALIZED:
                return Byte.valueOf(this.zzg);
            case SET_MEMOIZED_IS_INITIALIZED:
                this.zzg = obj == null ? (byte) 0 : (byte) 1;
                return null;
            case BUILD_MESSAGE_INFO:
                return zzbv(zzh, "\u0001\u0005\u0000\u0001\u0001\u0005\u0005\u0000\u0001\u0001\u0001ဉ\u0000\u0002Л\u0003ည\u0001\u0004ည\u0002\u0005င\u0003", new Object[]{"zza", "zzb", "zzc", zzihv.class, "zzd", "zze", "zzf"});
            case NEW_MUTABLE_INSTANCE:
                return new zzihz();
            case NEW_BUILDER:
                return new zzihw(bArr);
            case GET_DEFAULT_INSTANCE:
                return zzh;
            case GET_PARSER:
                zziew zziewVar = zzi;
                if (zziewVar != null) {
                    return zziewVar;
                }
                synchronized (zzihz.class) {
                    zzicyVar = zzi;
                    if (zzicyVar == null) {
                        zzicyVar = new zzicy(zzh);
                        zzi = zzicyVar;
                    }
                    break;
                }
                return zzicyVar;
            default:
                throw null;
        }
    }
}
