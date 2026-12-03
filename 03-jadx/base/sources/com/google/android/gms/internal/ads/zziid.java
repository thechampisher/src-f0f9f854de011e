package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zziid extends zzidd implements zziep {
    private static final zziid zzi;
    private static volatile zziew zzj;
    private int zza;
    private zziic zzb;
    private zzibz zzd;
    private zzibz zze;
    private int zzf;
    private zzibz zzg;
    private byte zzh = 2;
    private zzidp zzc = zzbM();

    static {
        zziid zziidVar = new zziid();
        zzi = zziidVar;
        zzidd.zzbu(zziid.class, zziidVar);
    }

    private zziid() {
        zzibz zzibzVar = zzibz.zza;
        this.zzd = zzibzVar;
        this.zze = zzibzVar;
        this.zzg = zzibzVar;
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        byte[] bArr = null;
        switch (zzidcVar) {
            case GET_MEMOIZED_IS_INITIALIZED:
                return Byte.valueOf(this.zzh);
            case SET_MEMOIZED_IS_INITIALIZED:
                this.zzh = obj == null ? (byte) 0 : (byte) 1;
                return null;
            case BUILD_MESSAGE_INFO:
                return zzbv(zzi, "\u0001\u0006\u0000\u0001\u0001\u0006\u0006\u0000\u0001\u0001\u0001ဉ\u0000\u0002Л\u0003ည\u0001\u0004ည\u0002\u0005င\u0003\u0006ည\u0004", new Object[]{"zza", "zzb", "zzc", zzihv.class, "zzd", "zze", "zzf", "zzg"});
            case NEW_MUTABLE_INSTANCE:
                return new zziid();
            case NEW_BUILDER:
                return new zziia(bArr);
            case GET_DEFAULT_INSTANCE:
                return zzi;
            case GET_PARSER:
                zziew zziewVar = zzj;
                if (zziewVar != null) {
                    return zziewVar;
                }
                synchronized (zziid.class) {
                    zzicyVar = zzj;
                    if (zzicyVar == null) {
                        zzicyVar = new zzicy(zzi);
                        zzj = zzicyVar;
                    }
                    break;
                }
                return zzicyVar;
            default:
                throw null;
        }
    }
}
