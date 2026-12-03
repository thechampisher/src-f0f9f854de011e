package com.google.android.gms.internal.ads;

import java.io.IOException;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public abstract class zziq implements zzmt, zzmv {
    private final int zzb;
    private zzmw zzd;
    private int zze;
    private zzpy zzf;
    private zzdo zzg;
    private int zzh;
    private zzyl zzi;
    private zzv[] zzj;
    private long zzk;
    private long zzl;
    private boolean zzn;
    private boolean zzo;
    private zzwt zzq;
    private zzmu zzr;
    private final Object zza = new Object();
    private final zzlp zzc = new zzlp();
    private long zzm = Long.MIN_VALUE;
    private zzbf zzp = zzbf.zza;

    public zziq(int i) {
        this.zzb = i;
    }

    private final void zzae(long j, boolean z, boolean z2) throws zzjd {
        this.zzn = false;
        this.zzl = j;
        this.zzm = j;
        if (!z2) {
            z2 = zzR(j) != 0;
        }
        zzA(j, z, z2);
    }

    protected void zzA(long j, boolean z, boolean z2) throws zzjd {
        throw null;
    }

    protected void zzB() throws zzjd {
    }

    protected void zzC() {
    }

    protected void zzD() {
        throw null;
    }

    protected void zzE() {
    }

    protected void zzF() {
    }

    protected void zzG(zzbf zzbfVar) {
    }

    protected final long zzH() {
        return this.zzl;
    }

    protected final zzlp zzI() {
        zzlp zzlpVar = this.zzc;
        zzlpVar.zza = null;
        zzlpVar.zzb = null;
        return zzlpVar;
    }

    protected final zzbf zzN() {
        return this.zzp;
    }

    protected final zzwt zzO() {
        return this.zzq;
    }

    protected final zzjd zzP(Throwable th, zzv zzvVar, boolean z, int i) {
        int iZzad = 4;
        if (zzvVar != null && !this.zzo) {
            this.zzo = true;
            try {
                iZzad = zzad(zzvVar) & 7;
            } catch (zzjd unused) {
            } finally {
                this.zzo = false;
            }
        }
        return zzjd.zzb(th, zzU(), this.zze, zzvVar, iZzad, this.zzq, z, i);
    }

    protected final int zzQ(zzlp zzlpVar, zzio zzioVar, int i) {
        zzyl zzylVar = this.zzi;
        zzylVar.getClass();
        int iZzd = zzylVar.zzd(zzlpVar, zzioVar, i);
        if (iZzd == -4) {
            if (zzioVar.zzb()) {
                this.zzm = Long.MIN_VALUE;
                return this.zzn ? -4 : -3;
            }
            long j = zzioVar.zze + this.zzk;
            zzioVar.zze = j;
            this.zzm = Math.max(this.zzm, j);
            return iZzd;
        }
        if (iZzd == -5) {
            zzv zzvVar = zzlpVar.zzb;
            zzvVar.getClass();
            long j2 = zzvVar.zzt;
            if (j2 != Long.MAX_VALUE) {
                zzt zztVarZza = zzvVar.zza();
                zztVarZza.zzs(j2 + this.zzk);
                zzlpVar.zzb = zztVarZza.zzN();
                return -5;
            }
        }
        return iZzd;
    }

    protected final void zzT() {
        zzmu zzmuVar;
        synchronized (this.zza) {
            zzmuVar = this.zzr;
        }
        if (zzmuVar != null) {
            zzmuVar.zza(this);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzmt, com.google.android.gms.internal.ads.zzmv
    public final int zza() {
        return this.zzb;
    }

    @Override // com.google.android.gms.internal.ads.zzmt
    public final zzmv zzb() {
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzmt
    public final void zzc(int i, zzpy zzpyVar, zzdo zzdoVar) {
        this.zze = i;
        this.zzf = zzpyVar;
        this.zzg = zzdoVar;
    }

    @Override // com.google.android.gms.internal.ads.zzmt
    public final void zzcT() throws zzjd {
        zzgsj.zzi(this.zzh == 1);
        this.zzh = 2;
        zzB();
    }

    @Override // com.google.android.gms.internal.ads.zzmt
    public final void zzcU(zzv[] zzvVarArr, zzyl zzylVar, long j, long j2, zzwt zzwtVar) throws zzjd {
        zzgsj.zzi(!this.zzn);
        this.zzi = zzylVar;
        this.zzq = zzwtVar;
        if (this.zzm == Long.MIN_VALUE) {
            this.zzm = j;
        }
        this.zzj = zzvVarArr;
        this.zzk = j2;
        zzz(zzvVarArr, j, j2, zzwtVar);
    }

    @Override // com.google.android.gms.internal.ads.zzmt
    public final zzyl zzcV() {
        return this.zzi;
    }

    @Override // com.google.android.gms.internal.ads.zzmt
    public final boolean zzcW() {
        return this.zzm == Long.MIN_VALUE;
    }

    @Override // com.google.android.gms.internal.ads.zzmt
    public zzlu zzd() {
        return null;
    }

    @Override // com.google.android.gms.internal.ads.zzmt
    public final int zze() {
        return this.zzh;
    }

    @Override // com.google.android.gms.internal.ads.zzmt
    public final void zzf(zzmw zzmwVar, zzv[] zzvVarArr, zzyl zzylVar, long j, boolean z, boolean z2, long j2, long j3, zzwt zzwtVar) throws zzjd {
        zzgsj.zzi(this.zzh == 0);
        this.zzd = zzmwVar;
        this.zzq = zzwtVar;
        this.zzh = 1;
        zzy(z, z2);
        zzcU(zzvVarArr, zzylVar, j2, j3, zzwtVar);
        zzae(j2, z, true);
    }

    @Override // com.google.android.gms.internal.ads.zzmt
    public final long zzk() {
        return this.zzm;
    }

    @Override // com.google.android.gms.internal.ads.zzmt
    public final void zzl() {
        this.zzn = true;
    }

    @Override // com.google.android.gms.internal.ads.zzmt
    public final boolean zzm() {
        return this.zzn;
    }

    @Override // com.google.android.gms.internal.ads.zzmt
    public final void zzo(zzbf zzbfVar) {
        if (Objects.equals(this.zzp, zzbfVar)) {
            return;
        }
        this.zzp = zzbfVar;
        zzG(zzbfVar);
    }

    @Override // com.google.android.gms.internal.ads.zzmt
    public final void zzp(long j, boolean z) throws zzjd {
        zzae(j, false, z);
    }

    @Override // com.google.android.gms.internal.ads.zzmt
    public final void zzq() {
        zzgsj.zzi(this.zzh == 2);
        this.zzh = 1;
        zzC();
    }

    @Override // com.google.android.gms.internal.ads.zzmt
    public final void zzr() {
        zzgsj.zzi(this.zzh == 1);
        zzlp zzlpVar = this.zzc;
        zzlpVar.zza = null;
        zzlpVar.zzb = null;
        this.zzh = 0;
        this.zzi = null;
        this.zzj = null;
        this.zzn = false;
        zzD();
        this.zzq = null;
    }

    @Override // com.google.android.gms.internal.ads.zzmt
    public final void zzs() {
        zzgsj.zzi(this.zzh == 0);
        zzlp zzlpVar = this.zzc;
        zzlpVar.zza = null;
        zzlpVar.zzb = null;
        zzE();
    }

    @Override // com.google.android.gms.internal.ads.zzmt
    public final void zzt() {
        zzgsj.zzi(this.zzh == 0);
        zzF();
    }

    @Override // com.google.android.gms.internal.ads.zzmv
    public int zzu() throws zzjd {
        return 0;
    }

    @Override // com.google.android.gms.internal.ads.zzmv
    public final void zzv(zzmu zzmuVar) {
        synchronized (this.zza) {
            this.zzr = zzmuVar;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzmv
    public final void zzw() {
        synchronized (this.zza) {
            this.zzr = null;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzmo
    public void zzx(int i, Object obj) throws zzjd {
    }

    protected void zzy(boolean z, boolean z2) throws zzjd {
    }

    protected void zzz(zzv[] zzvVarArr, long j, long j2, zzwt zzwtVar) throws zzjd {
    }

    protected final zzv[] zzJ() {
        zzv[] zzvVarArr = this.zzj;
        zzvVarArr.getClass();
        return zzvVarArr;
    }

    protected final zzmw zzK() {
        zzmw zzmwVar = this.zzd;
        zzmwVar.getClass();
        return zzmwVar;
    }

    protected final zzpy zzL() {
        zzpy zzpyVar = this.zzf;
        zzpyVar.getClass();
        return zzpyVar;
    }

    protected final zzdo zzM() {
        zzdo zzdoVar = this.zzg;
        zzdoVar.getClass();
        return zzdoVar;
    }

    protected final int zzR(long j) {
        zzyl zzylVar = this.zzi;
        zzylVar.getClass();
        return zzylVar.zze(j - this.zzk);
    }

    protected final boolean zzS() {
        if (zzcW()) {
            return this.zzn;
        }
        zzyl zzylVar = this.zzi;
        zzylVar.getClass();
        return zzylVar.zzb();
    }

    @Override // com.google.android.gms.internal.ads.zzmt
    public final void zzn() throws IOException {
        zzyl zzylVar = this.zzi;
        zzylVar.getClass();
        zzylVar.zzc();
    }
}
