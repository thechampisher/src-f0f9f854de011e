package com.google.android.gms.internal.ads;

import java.util.List;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzijn extends zzidd implements zziep {
    private static final zzijn zzR;
    private static volatile zziew zzS;
    private zzijj zzA;
    private zzihp zzC;
    private zzihh zzE;
    private zziii zzG;
    private int zzH;
    private long zzK;
    private zzijm zzL;
    private zziin zzM;
    private zzijg zzO;
    private int zza;
    private int zzb;
    private int zzc;
    private zzihl zzg;
    private zziit zzk;
    private boolean zzl;
    private boolean zzo;
    private boolean zzp;
    private zzija zzv;
    private boolean zzw;
    private byte zzQ = 2;
    private String zzd = "";
    private String zze = "";
    private String zzf = "";
    private zzidp zzh = zzbM();
    private zzidp zzi = zzbM();
    private String zzj = "";
    private zzidp zzm = zzidd.zzbM();
    private String zzn = "";
    private zzibz zzu = zzibz.zza;
    private String zzx = "";
    private zzidp zzy = zzidd.zzbM();
    private zzidp zzz = zzidd.zzbM();
    private zzidp zzB = zzbM();
    private String zzD = "";
    private zzidp zzF = zzbM();
    private zzidp zzI = zzbM();
    private zzidp zzJ = zzbM();
    private String zzN = "";
    private zzidp zzP = zzbM();

    static {
        zzijn zzijnVar = new zzijn();
        zzR = zzijnVar;
        zzidd.zzbu(zzijn.class, zzijnVar);
    }

    private zzijn() {
    }

    public static zzihj zzg() {
        return (zzihj) zzR.zzbn();
    }

    public final String zzc() {
        return this.zzd;
    }

    public final List zzd() {
        return this.zzh;
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        byte[] bArr = null;
        switch (zzidcVar) {
            case GET_MEMOIZED_IS_INITIALIZED:
                return Byte.valueOf(this.zzQ);
            case SET_MEMOIZED_IS_INITIALIZED:
                this.zzQ = obj == null ? (byte) 0 : (byte) 1;
                return null;
            case BUILD_MESSAGE_INFO:
                return zzbv(zzR, "\u0001%\u0000\u0001\u0001%%\u0000\n\u0001\u0001ဈ\u0002\u0002ဈ\u0003\u0003ဈ\u0004\u0004Л\u0005ဇ\b\u0006\u001a\u0007ဈ\t\bဇ\n\tဇ\u000b\n᠌\u0000\u000b᠌\u0001\fဉ\u0005\rဈ\u0006\u000eဉ\u0007\u000fည\f\u0010\u001b\u0011ဉ\r\u0012ဇ\u000e\u0013ဈ\u000f\u0014\u001a\u0015\u001a\u0016ဉ\u0010\u0017\u001b\u0018ဉ\u0011\u0019ဈ\u0012\u001aဉ\u0013\u001b\u001b\u001cဉ\u0014\u001d᠌\u0015\u001e\u001b\u001f\u001b ဂ\u0016!ဉ\u0017\"ဉ\u0018#ဈ\u0019$ဉ\u001a%\u001b", new Object[]{"zza", "zzd", "zze", "zzf", "zzh", zziiy.class, "zzl", "zzm", "zzn", "zzo", "zzp", "zzb", zziiu.zza, "zzc", zzihi.zza, "zzg", "zzj", "zzk", "zzu", "zzi", zzijr.class, "zzv", "zzw", "zzx", "zzy", "zzz", "zzA", "zzB", zzijx.class, "zzC", "zzD", "zzE", "zzF", zziht.class, "zzG", "zzH", zzijh.zza, "zzI", zziil.class, "zzJ", zziiq.class, "zzK", "zzL", "zzM", "zzN", "zzO", "zzP", zzijd.class});
            case NEW_MUTABLE_INSTANCE:
                return new zzijn();
            case NEW_BUILDER:
                return new zzihj(bArr);
            case GET_DEFAULT_INSTANCE:
                return zzR;
            case GET_PARSER:
                zziew zziewVar = zzS;
                if (zziewVar != null) {
                    return zziewVar;
                }
                synchronized (zzijn.class) {
                    zzicyVar = zzS;
                    if (zzicyVar == null) {
                        zzicyVar = new zzicy(zzR);
                        zzS = zzicyVar;
                    }
                    break;
                }
                return zzicyVar;
            default:
                throw null;
        }
    }

    public final String zze() {
        return this.zzj;
    }

    final /* synthetic */ void zzh(String str) {
        this.zza |= 4;
        this.zzd = str;
    }

    final /* synthetic */ void zzi(String str) {
        this.zza |= 8;
        this.zze = str;
    }

    final /* synthetic */ void zzj(zzihl zzihlVar) {
        zzihlVar.getClass();
        this.zzg = zzihlVar;
        this.zza |= 32;
    }

    final /* synthetic */ void zzk(zziiy zziiyVar) {
        zziiyVar.getClass();
        zzidp zzidpVar = this.zzh;
        if (!zzidpVar.zza()) {
            this.zzh = zzidd.zzbN(zzidpVar);
        }
        this.zzh.add(zziiyVar);
    }

    final /* synthetic */ void zzl(String str) {
        this.zza |= 64;
        this.zzj = str;
    }

    final /* synthetic */ void zzm() {
        this.zza &= -65;
        this.zzj = zzR.zzj;
    }

    final /* synthetic */ void zzn(zziit zziitVar) {
        zziitVar.getClass();
        this.zzk = zziitVar;
        this.zza |= 128;
    }

    final /* synthetic */ void zzo(zzija zzijaVar) {
        zzijaVar.getClass();
        this.zzv = zzijaVar;
        this.zza |= 8192;
    }

    final /* synthetic */ void zzp(Iterable iterable) {
        zzidp zzidpVar = this.zzy;
        if (!zzidpVar.zza()) {
            this.zzy = zzidd.zzbN(zzidpVar);
        }
        zzibi.zzaW(iterable, this.zzy);
    }

    final /* synthetic */ void zzq(Iterable iterable) {
        zzidp zzidpVar = this.zzz;
        if (!zzidpVar.zza()) {
            this.zzz = zzidd.zzbN(zzidpVar);
        }
        zzibi.zzaW(iterable, this.zzz);
    }

    final /* synthetic */ void zzs(int i) {
        this.zzb = i - 1;
        this.zza |= 1;
    }
}
