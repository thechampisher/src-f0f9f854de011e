package com.google.android.gms.internal.ads;

import java.io.IOException;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzyk implements zzags {
    private boolean zzB;
    private final zzyf zza;
    private final zztw zzd;
    private final zztr zze;
    private zzyj zzf;
    private zzv zzg;
    private zztp zzh;
    private int zzp;
    private int zzq;
    private int zzr;
    private int zzs;
    private boolean zzw;
    private zzv zzz;
    private final zzyg zzb = new zzyg();
    private int zzi = 1000;
    private long[] zzj = new long[1000];
    private long[] zzk = new long[1000];
    private long[] zzn = new long[1000];
    private int[] zzm = new int[1000];
    private int[] zzl = new int[1000];
    private zzagr[] zzo = new zzagr[1000];
    private final zzyr zzc = new zzyr(zzyh.zza);
    private long zzt = Long.MIN_VALUE;
    private long zzu = Long.MIN_VALUE;
    private long zzv = Long.MIN_VALUE;
    private boolean zzy = true;
    private boolean zzx = true;
    private boolean zzA = true;

    protected zzyk(zzaaw zzaawVar, zztw zztwVar, zztr zztrVar) {
        this.zzd = zztwVar;
        this.zze = zztrVar;
        this.zza = new zzyf(zzaawVar);
    }

    private final synchronized void zzA() {
        this.zzs = 0;
        this.zza.zzb();
    }

    private final synchronized int zzB(zzlp zzlpVar, zzio zzioVar, boolean z, boolean z2, zzyg zzygVar) {
        zzioVar.zzd = false;
        if (!zzH()) {
            if (!z2 && !this.zzw) {
                zzv zzvVar = this.zzz;
                if (zzvVar == null || (!z && zzvVar == this.zzg)) {
                    return -3;
                }
                zzI(zzvVar, zzlpVar);
                return -5;
            }
            zzioVar.zzg(4);
            zzioVar.zze = Long.MIN_VALUE;
            return -4;
        }
        zzv zzvVar2 = ((zzyi) this.zzc.zza(this.zzq + this.zzs)).zza;
        if (!z && zzvVar2 == this.zzg) {
            int iZzM = zzM(this.zzs);
            if (!zzJ(iZzM)) {
                zzioVar.zzd = true;
                return -3;
            }
            zzioVar.zzg(this.zzm[iZzM]);
            if (this.zzs == this.zzp - 1 && (z2 || this.zzw)) {
                zzioVar.zzh(536870912);
            }
            zzioVar.zze = this.zzn[iZzM];
            zzygVar.zza = this.zzl[iZzM];
            zzygVar.zzb = this.zzk[iZzM];
            zzygVar.zzc = this.zzo[iZzM];
            return -4;
        }
        zzI(zzvVar2, zzlpVar);
        return -5;
    }

    private final synchronized boolean zzC(zzv zzvVar) {
        this.zzy = false;
        if (Objects.equals(zzvVar, this.zzz)) {
            return false;
        }
        zzyr zzyrVar = this.zzc;
        if (zzyrVar.zzf() || !((zzyi) zzyrVar.zzc()).zza.equals(zzvVar)) {
            this.zzz = zzvVar;
        } else {
            this.zzz = ((zzyi) zzyrVar.zzc()).zza;
        }
        boolean z = this.zzA;
        zzv zzvVar2 = this.zzz;
        this.zzA = z & zzas.zzd(zzvVar2.zzo, zzvVar2.zzk);
        this.zzB = false;
        return true;
    }

    /* JADX WARN: Code duplicated, block: B:21:0x002e  */
    private final synchronized long zzD(long j, boolean z, boolean z2) throws Throwable {
        Throwable th;
        try {
            try {
                int i = this.zzp;
                if (i != 0) {
                    long[] jArr = this.zzn;
                    int i2 = this.zzr;
                    if (j >= jArr[i2]) {
                        if (z2) {
                            try {
                                int i3 = this.zzs;
                                if (i3 != i) {
                                    i = i3 + 1;
                                }
                            } catch (Throwable th2) {
                                th = th2;
                                throw th;
                            }
                        }
                        int iZzK = zzK(i2, i, j, false);
                        if (iZzK != -1) {
                            return zzL(iZzK);
                        }
                    }
                }
                return -1L;
            } catch (Throwable th3) {
                th = th3;
                th = th;
                throw th;
            }
        } catch (Throwable th4) {
            th = th4;
        }
    }

    private final synchronized long zzE() {
        int i = this.zzp;
        if (i == 0) {
            return -1L;
        }
        return zzL(i);
    }

    private final void zzF() {
        if (this.zzh != null) {
            this.zzh = null;
            this.zzg = null;
        }
    }

    private final synchronized void zzG(long j, int i, long j2, int i2, zzagr zzagrVar) {
        int i3 = this.zzp;
        if (i3 > 0) {
            int iZzM = zzM(i3 - 1);
            zzgsj.zza(this.zzk[iZzM] + ((long) this.zzl[iZzM]) <= j2);
        }
        this.zzw = (536870912 & i) != 0;
        this.zzv = Math.max(this.zzv, j);
        int iZzM2 = zzM(this.zzp);
        this.zzn[iZzM2] = j;
        this.zzk[iZzM2] = j2;
        this.zzl[iZzM2] = i2;
        this.zzm[iZzM2] = i;
        this.zzo[iZzM2] = zzagrVar;
        this.zzj[iZzM2] = 0;
        zzyr zzyrVar = this.zzc;
        if (zzyrVar.zzf() || !((zzyi) zzyrVar.zzc()).zza.equals(this.zzz)) {
            zzv zzvVar = this.zzz;
            if (zzvVar == null) {
                throw null;
            }
            zzyrVar.zzb(this.zzq + this.zzp, new zzyi(zzvVar, zztv.zzb, null));
        }
        int i4 = this.zzp + 1;
        this.zzp = i4;
        int i5 = this.zzi;
        if (i4 == i5) {
            int i6 = i5 + 1000;
            long[] jArr = new long[i6];
            long[] jArr2 = new long[i6];
            long[] jArr3 = new long[i6];
            int[] iArr = new int[i6];
            int[] iArr2 = new int[i6];
            zzagr[] zzagrVarArr = new zzagr[i6];
            int i7 = this.zzr;
            int i8 = i5 - i7;
            System.arraycopy(this.zzk, i7, jArr2, 0, i8);
            System.arraycopy(this.zzn, this.zzr, jArr3, 0, i8);
            System.arraycopy(this.zzm, this.zzr, iArr, 0, i8);
            System.arraycopy(this.zzl, this.zzr, iArr2, 0, i8);
            System.arraycopy(this.zzo, this.zzr, zzagrVarArr, 0, i8);
            System.arraycopy(this.zzj, this.zzr, jArr, 0, i8);
            int i9 = this.zzr;
            System.arraycopy(this.zzk, 0, jArr2, i8, i9);
            System.arraycopy(this.zzn, 0, jArr3, i8, i9);
            System.arraycopy(this.zzm, 0, iArr, i8, i9);
            System.arraycopy(this.zzl, 0, iArr2, i8, i9);
            System.arraycopy(this.zzo, 0, zzagrVarArr, i8, i9);
            System.arraycopy(this.zzj, 0, jArr, i8, i9);
            this.zzk = jArr2;
            this.zzn = jArr3;
            this.zzm = iArr;
            this.zzl = iArr2;
            this.zzo = zzagrVarArr;
            this.zzj = jArr;
            this.zzr = 0;
            this.zzi = i6;
        }
    }

    private final boolean zzH() {
        return this.zzs != this.zzp;
    }

    private final void zzI(zzv zzvVar, zzlp zzlpVar) {
        zzv zzvVar2 = this.zzg;
        zzq zzqVar = zzvVar2 == null ? null : zzvVar2.zzs;
        this.zzg = zzvVar;
        zzq zzqVar2 = zzvVar.zzs;
        zztw zztwVar = this.zzd;
        zzlpVar.zzb = zzvVar.zzb(zztwVar.zzb(zzvVar));
        zzlpVar.zza = this.zzh;
        if (zzvVar2 == null || !Objects.equals(zzqVar, zzqVar2)) {
            zztp zztpVarZza = zztwVar.zza(this.zze, zzvVar);
            this.zzh = zztpVarZza;
            zzlpVar.zza = zztpVarZza;
        }
    }

    private final boolean zzJ(int i) {
        if (this.zzh == null) {
            return true;
        }
        int i2 = this.zzm[i];
        return false;
    }

    private final int zzK(int i, int i2, long j, boolean z) {
        int i3 = -1;
        for (int i4 = 0; i4 < i2; i4++) {
            long j2 = this.zzn[i];
            if (j2 > j) {
                break;
            }
            if (!z || (this.zzm[i] & 1) != 0) {
                if (j2 == j) {
                    return i4;
                }
                i3 = i4;
            }
            i++;
            if (i == this.zzi) {
                i = 0;
            }
        }
        return i3;
    }

    private final int zzM(int i) {
        int i2 = this.zzr + i;
        int i3 = this.zzi;
        return i2 < i3 ? i2 : i2 - i3;
    }

    @Override // com.google.android.gms.internal.ads.zzags
    public final int zzb(zzj zzjVar, int i, boolean z, int i2) throws IOException {
        return this.zza.zzg(zzjVar, i, z);
    }

    @Override // com.google.android.gms.internal.ads.zzags
    public final void zzd(zzes zzesVar, int i, int i2) {
        this.zza.zzh(zzesVar, i);
    }

    @Override // com.google.android.gms.internal.ads.zzags
    public final void zze(long j, int i, int i2, int i3, zzagr zzagrVar) {
        if (this.zzx) {
            if ((i & 1) == 0) {
                return;
            } else {
                this.zzx = false;
            }
        }
        if (this.zzA) {
            if (j < this.zzt) {
                return;
            }
            if ((i & 1) == 0) {
                if (!this.zzB) {
                    String strValueOf = String.valueOf(this.zzz);
                    String.valueOf(strValueOf);
                    zzef.zzc("SampleQueue", "Overriding unexpected non-sync sample for format: ".concat(String.valueOf(strValueOf)));
                    this.zzB = true;
                }
                i |= 1;
            }
        }
        zzG(j, i, (this.zza.zzf() - ((long) i2)) - ((long) i3), i2, zzagrVar);
    }

    public final void zzf() {
        zzg(true);
        zzF();
    }

    public final void zzg(boolean z) {
        this.zza.zza();
        this.zzp = 0;
        this.zzq = 0;
        this.zzr = 0;
        this.zzs = 0;
        this.zzx = true;
        this.zzt = Long.MIN_VALUE;
        this.zzu = Long.MIN_VALUE;
        this.zzv = Long.MIN_VALUE;
        this.zzw = false;
        this.zzc.zze();
        if (z) {
            this.zzz = null;
            this.zzy = true;
            this.zzA = true;
        }
    }

    public final void zzh(long j) {
        this.zzt = j;
    }

    public final int zzi() {
        return this.zzq + this.zzp;
    }

    public final void zzj() {
        zzx();
        zzF();
    }

    public final void zzk() throws IOException {
        zztp zztpVar = this.zzh;
        if (zztpVar != null) {
            throw zztpVar.zza();
        }
    }

    public final int zzl() {
        return this.zzq;
    }

    public final int zzm() {
        return this.zzq + this.zzs;
    }

    public final synchronized zzv zzn() {
        if (this.zzy) {
            return null;
        }
        return this.zzz;
    }

    public final synchronized long zzo() {
        return this.zzv;
    }

    public final synchronized boolean zzp() {
        return this.zzw;
    }

    public final synchronized boolean zzq(boolean z) {
        boolean z2 = true;
        if (zzH()) {
            if (((zzyi) this.zzc.zza(this.zzq + this.zzs)).zza != this.zzg) {
                return true;
            }
            return zzJ(zzM(this.zzs));
        }
        if (!z && !this.zzw) {
            zzv zzvVar = this.zzz;
            if (zzvVar == null) {
                z2 = false;
            } else if (zzvVar == this.zzg) {
                return false;
            }
        }
        return z2;
    }

    public final int zzr(zzlp zzlpVar, zzio zzioVar, int i, boolean z) {
        boolean z2 = (i & 2) != 0;
        zzyg zzygVar = this.zzb;
        int iZzB = zzB(zzlpVar, zzioVar, z2, z, zzygVar);
        if (iZzB != -4) {
            return iZzB;
        }
        if (!zzioVar.zzb()) {
            int i2 = i & 1;
            if ((i & 4) == 0) {
                if (i2 != 0) {
                    this.zza.zzd(zzioVar, zzygVar);
                    return -4;
                }
                this.zza.zzc(zzioVar, zzygVar);
            } else if (i2 != 0) {
                return -4;
            }
            this.zzs++;
        }
        return -4;
    }

    public final synchronized boolean zzs(int i) {
        zzA();
        int i2 = this.zzq;
        if (i >= i2 && i <= this.zzp + i2) {
            this.zzt = Long.MIN_VALUE;
            this.zzs = i - i2;
            return true;
        }
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:36:0x0069  */
    public final synchronized boolean zzt(long j, boolean z) throws Throwable {
        Throwable th;
        zzyk zzykVar;
        long j2;
        int iZzK;
        try {
            try {
                zzA();
                int i = this.zzs;
                int iZzM = zzM(i);
                if (zzH() && j >= this.zzn[iZzM]) {
                    if (j > this.zzv) {
                        if (z) {
                            z = true;
                        }
                    }
                    if (this.zzA) {
                        try {
                            int i2 = this.zzp - i;
                            int i3 = 0;
                            while (true) {
                                if (i3 >= i2) {
                                    if (!z) {
                                        zzykVar = this;
                                        j2 = j;
                                        iZzK = -1;
                                        break;
                                    }
                                    j2 = j;
                                    iZzK = i2;
                                    zzykVar = this;
                                    break;
                                }
                                if (this.zzn[iZzM] >= j) {
                                    zzykVar = this;
                                    j2 = j;
                                    iZzK = i3;
                                    break;
                                }
                                iZzM++;
                                if (iZzM == this.zzi) {
                                    iZzM = 0;
                                }
                                i3++;
                            }
                        } catch (Throwable th2) {
                            th = th2;
                            throw th;
                        }
                    } else {
                        zzykVar = this;
                        j2 = j;
                        iZzK = zzykVar.zzK(iZzM, this.zzp - i, j2, true);
                    }
                    if (iZzK != -1) {
                        zzykVar.zzt = j2;
                        zzykVar.zzs += iZzK;
                        return true;
                    }
                }
                return false;
            } catch (Throwable th3) {
                th = th3;
                th = th;
                throw th;
            }
        } catch (Throwable th4) {
            th = th4;
            th = th;
            throw th;
        }
    }

    public final synchronized int zzu(long j, boolean z) {
        Throwable th;
        try {
            try {
                int i = this.zzs;
                int iZzM = zzM(i);
                if (zzH() && j >= this.zzn[iZzM]) {
                    if (j <= this.zzv || !z) {
                        int iZzK = zzK(iZzM, this.zzp - i, j, true);
                        if (iZzK == -1) {
                            return 0;
                        }
                        return iZzK;
                    }
                    try {
                        return this.zzp - i;
                    } catch (Throwable th2) {
                        th = th2;
                    }
                    throw th;
                }
                return 0;
            } catch (Throwable th3) {
                th = th3;
                th = th;
            }
        } catch (Throwable th4) {
            th = th4;
            th = th;
        }
    }

    public final synchronized void zzv(int i) {
        boolean z = false;
        if (i >= 0) {
            try {
                if (this.zzs + i <= this.zzp) {
                    z = true;
                }
            } catch (Throwable th) {
                throw th;
            }
        }
        zzgsj.zza(z);
        this.zzs += i;
    }

    public final void zzw(long j, boolean z, boolean z2) {
        this.zza.zze(zzD(j, false, z2));
    }

    public final void zzx() {
        this.zza.zze(zzE());
    }

    public final void zzy(zzyj zzyjVar) {
        this.zzf = zzyjVar;
    }

    @Override // com.google.android.gms.internal.ads.zzags
    public final void zzz(zzv zzvVar) {
        boolean zZzC = zzC(zzvVar);
        zzyj zzyjVar = this.zzf;
        if (zzyjVar == null || !zZzC) {
            return;
        }
        zzyjVar.zzy(zzvVar);
    }

    private final long zzL(int i) {
        long j = this.zzu;
        long jMax = Long.MIN_VALUE;
        if (i != 0) {
            int iZzM = zzM(i - 1);
            for (int i2 = 0; i2 < i; i2++) {
                jMax = Math.max(jMax, this.zzn[iZzM]);
                if ((this.zzm[iZzM] & 1) != 0) {
                    break;
                }
                iZzM--;
                if (iZzM == -1) {
                    iZzM = this.zzi - 1;
                }
            }
        }
        this.zzu = Math.max(j, jMax);
        this.zzp -= i;
        int i3 = this.zzq + i;
        this.zzq = i3;
        int i4 = this.zzr + i;
        this.zzr = i4;
        int i5 = this.zzi;
        if (i4 >= i5) {
            this.zzr = i4 - i5;
        }
        int i6 = this.zzs - i;
        this.zzs = i6;
        if (i6 < 0) {
            this.zzs = 0;
        }
        this.zzc.zzd(i3);
        if (this.zzp != 0) {
            return this.zzk[this.zzr];
        }
        int i7 = this.zzr;
        if (i7 == 0) {
            i7 = this.zzi;
        }
        int i8 = i7 - 1;
        return this.zzk[i8] + ((long) this.zzl[i8]);
    }
}
