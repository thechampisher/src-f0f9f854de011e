package com.google.android.gms.internal.ads;

import androidx.media3.common.C;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzgcf extends zzidd implements zziep {
    private static final zzgcf zzC;
    private static volatile zziew zzD;
    private boolean zzB;
    private int zza;
    private int zzb;
    private boolean zze;
    private boolean zzf;
    private zzgcx zzi;
    private boolean zzj;
    private zzgcz zzm;
    private int zzc = 1;
    private boolean zzd = true;
    private String zzg = "unknown_host";
    private boolean zzh = true;
    private long zzk = 100;
    private long zzl = 2000;
    private long zzn = 10;
    private long zzo = 100;
    private long zzp = 20000;
    private String zzu = "";
    private String zzv = "";
    private long zzw = 500;
    private long zzx = C.DEFAULT_MAX_SEEK_TO_PREVIOUS_POSITION_MS;
    private boolean zzy = true;
    private boolean zzz = true;
    private boolean zzA = true;

    static {
        zzgcf zzgcfVar = new zzgcf();
        zzC = zzgcfVar;
        zzidd.zzbu(zzgcf.class, zzgcfVar);
    }

    private zzgcf() {
    }

    public static zzgce zzw() {
        return (zzgce) zzC.zzbn();
    }

    final /* synthetic */ void zzA(long j) {
        this.zza |= 512;
        this.zzk = j;
    }

    final /* synthetic */ void zzB(long j) {
        this.zza |= 1024;
        this.zzl = j;
    }

    final /* synthetic */ void zzC(zzgcz zzgczVar) {
        zzgczVar.getClass();
        this.zzm = zzgczVar;
        this.zza |= 2048;
    }

    final /* synthetic */ void zzD(long j) {
        this.zza |= 262144;
        this.zzx = j;
    }

    final /* synthetic */ void zzE(boolean z) {
        this.zza |= 524288;
        this.zzy = z;
    }

    public final int zzG() {
        int iZza = zzgch.zza(this.zzb);
        if (iZza == 0) {
            return 1;
        }
        return iZza;
    }

    public final int zzH() {
        int iZza = zzgch.zza(this.zzc);
        if (iZza == 0) {
            return 2;
        }
        return iZza;
    }

    final /* synthetic */ void zzI(int i) {
        this.zzb = i - 1;
        this.zza |= 1;
    }

    public final boolean zza() {
        return this.zzd;
    }

    public final boolean zzb() {
        return this.zze;
    }

    public final boolean zzc() {
        return this.zzf;
    }

    public final String zzd() {
        return this.zzg;
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            zzidj zzidjVar = zzgcg.zza;
            return zzbv(zzC, "\u0004\u0017\u0000\u0001\u0001\u0018\u0017\u0000\u0000\u0000\u0001᠌\u0000\u0003ဈ\u0005\u0004ဇ\u0006\u0005ဉ\u0007\u0006ဇ\b\u0007ဂ\n\bဉ\u000b\tဇ\u0002\nဂ\f\u000bဂ\r\fဂ\u000e\rဈ\u000f\u000eဈ\u0010\u000fဂ\u0011\u0010ဂ\u0012\u0011ဇ\u0013\u0012ဂ\t\u0013ဇ\u0014\u0014ဇ\u0015\u0015ဇ\u0016\u0016᠌\u0001\u0017ဇ\u0003\u0018ဇ\u0004", new Object[]{"zza", "zzb", zzidjVar, "zzg", "zzh", "zzi", "zzj", "zzl", "zzm", "zzd", "zzn", "zzo", "zzp", "zzu", "zzv", "zzw", "zzx", "zzy", "zzk", "zzz", "zzA", "zzB", "zzc", zzidjVar, "zze", "zzf"});
        }
        if (iOrdinal == 3) {
            return new zzgcf();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzgce(bArr);
        }
        if (iOrdinal == 5) {
            return zzC;
        }
        if (iOrdinal != 6) {
            throw null;
        }
        zziew zziewVar = zzD;
        if (zziewVar != null) {
            return zziewVar;
        }
        synchronized (zzgcf.class) {
            zzicyVar = zzD;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzC);
                zzD = zzicyVar;
            }
        }
        return zzicyVar;
    }

    public final boolean zze() {
        return this.zzh;
    }

    public final zzgcx zzg() {
        zzgcx zzgcxVar = this.zzi;
        return zzgcxVar == null ? zzgcx.zzg() : zzgcxVar;
    }

    public final boolean zzh() {
        return this.zzj;
    }

    public final long zzi() {
        return this.zzk;
    }

    public final long zzj() {
        return this.zzl;
    }

    public final zzgcz zzk() {
        zzgcz zzgczVar = this.zzm;
        return zzgczVar == null ? zzgcz.zzj() : zzgczVar;
    }

    public final long zzl() {
        return this.zzn;
    }

    public final long zzm() {
        return this.zzo;
    }

    public final long zzn() {
        return this.zzp;
    }

    public final String zzo() {
        return this.zzu;
    }

    public final String zzp() {
        return this.zzv;
    }

    public final long zzq() {
        return this.zzw;
    }

    public final long zzr() {
        return this.zzx;
    }

    public final boolean zzs() {
        return this.zzy;
    }

    public final boolean zzt() {
        return this.zzz;
    }

    public final boolean zzu() {
        return this.zzA;
    }

    public final boolean zzv() {
        return this.zzB;
    }

    final /* synthetic */ void zzx(boolean z) {
        this.zza |= 4;
        this.zzd = z;
    }

    final /* synthetic */ void zzy(String str) {
        str.getClass();
        this.zza |= 32;
        this.zzg = str;
    }

    final /* synthetic */ void zzz(zzgcx zzgcxVar) {
        zzgcxVar.getClass();
        this.zzi = zzgcxVar;
        this.zza |= 128;
    }
}
