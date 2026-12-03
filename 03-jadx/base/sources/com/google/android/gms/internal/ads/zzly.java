package com.google.android.gms.internal.ads;

import android.util.Pair;
import androidx.media3.exoplayer.MediaPeriodQueue;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzly {
    private final zznf zzc;
    private final zzdy zzd;
    private long zze;
    private int zzf;
    private boolean zzg;
    private zzjn zzh;
    private zzlv zzi;
    private zzlv zzj;
    private zzlv zzk;
    private zzlv zzl;
    private zzlv zzm;
    private int zzn;
    private Object zzo;
    private long zzp;
    private final zzlg zzr;
    private final zzbd zza = new zzbd();
    private final zzbe zzb = new zzbe();
    private List zzq = new ArrayList();

    public zzly(zznf zznfVar, zzdy zzdyVar, zzlg zzlgVar, zzjn zzjnVar) {
        this.zzc = zznfVar;
        this.zzd = zzdyVar;
        this.zzr = zzlgVar;
        this.zzh = zzjnVar;
    }

    private static zzwt zzA(zzbf zzbfVar, Object obj, long j, long j2, zzbe zzbeVar, zzbd zzbdVar) {
        zzbfVar.zzo(obj, zzbdVar);
        zzbfVar.zzb(zzbdVar.zzc, zzbeVar, 0L);
        zzbfVar.zze(obj);
        zzbdVar.zzb();
        zzbfVar.zzo(obj, zzbdVar);
        int iZze = zzbdVar.zze(j);
        return iZze == -1 ? new zzwt(obj, j2, zzbdVar.zzf(j)) : new zzwt(obj, iZze, zzbdVar.zzd(iZze), j2);
    }

    private final void zzB() {
        int i = zzgvm.zzd;
        final zzgvj zzgvjVar = new zzgvj();
        for (zzlv zzlvVarZzp = this.zzi; zzlvVarZzp != null; zzlvVarZzp = zzlvVarZzp.zzp()) {
            zzgvjVar.zzf(zzlvVarZzp.zzg.zza);
        }
        zzlv zzlvVar = this.zzj;
        final zzwt zzwtVar = zzlvVar == null ? null : zzlvVar.zzg.zza;
        this.zzd.zzm(new Runnable() { // from class: com.google.android.gms.internal.ads.zzlx
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zzz(zzgvjVar, zzwtVar);
            }
        });
    }

    private final long zzC(Object obj) {
        for (int i = 0; i < this.zzq.size(); i++) {
            zzlv zzlvVar = (zzlv) this.zzq.get(i);
            if (zzlvVar.zzb.equals(obj)) {
                return zzlvVar.zzg.zza.zzd;
            }
        }
        return -1L;
    }

    private final int zzD(zzbf zzbfVar) {
        zzbf zzbfVar2;
        zzlv zzlvVarZzp = this.zzi;
        if (zzlvVarZzp == null) {
            return 0;
        }
        int iZze = zzbfVar.zze(zzlvVarZzp.zzb);
        while (true) {
            zzbfVar2 = zzbfVar;
            iZze = zzbfVar2.zzl(iZze, this.zza, this.zzb, this.zzf, this.zzg);
            while (true) {
                zzlvVarZzp.getClass();
                if (zzlvVarZzp.zzp() == null || zzlvVarZzp.zzg.zzh) {
                    break;
                }
                zzlvVarZzp = zzlvVarZzp.zzp();
            }
            zzlv zzlvVarZzp2 = zzlvVarZzp.zzp();
            if (iZze == -1 || zzlvVarZzp2 == null || zzbfVar2.zze(zzlvVarZzp2.zzb) != iZze) {
                break;
            }
            zzlvVarZzp = zzlvVarZzp2;
            zzbfVar = zzbfVar2;
        }
        int iZzs = zzs(zzlvVarZzp);
        zzlvVarZzp.zzg = zzx(zzbfVar2, zzlvVarZzp.zzg);
        return iZzs;
    }

    private final zzlw zzE(zzbf zzbfVar, zzlv zzlvVar, long j) {
        zzbf zzbfVar2;
        long j2;
        zzbe zzbeVar;
        Object obj;
        long j3;
        long j4;
        long j5;
        zzlw zzlwVar = zzlvVar.zzg;
        long jZza = zzlvVar.zza();
        long j6 = zzlwVar.zze;
        long j7 = (jZza + j6) - j;
        if (!zzlwVar.zzh) {
            zzwt zzwtVar = zzlwVar.zza;
            Object obj2 = zzwtVar.zza;
            zzbd zzbdVar = this.zza;
            zzbfVar.zzo(obj2, zzbdVar);
            boolean z = zzlwVar.zzg;
            if (!zzwtVar.zzb()) {
                int i = zzwtVar.zze;
                if (i != -1) {
                    zzbdVar.zzi(i);
                }
                int iZzd = zzbdVar.zzd(i);
                zzbdVar.zzk(i);
                if (iZzd != zzbdVar.zzg(i)) {
                    return zzG(zzbfVar, obj2, i, iZzd, j6, zzwtVar.zzd, false);
                }
                zzK(zzbfVar, obj2, i);
                return zzH(zzbfVar, obj2, 0L, j6, zzwtVar.zzd, false);
            }
            int i2 = zzwtVar.zzb;
            if (zzbdVar.zzg(i2) == -1) {
                return null;
            }
            int iZza = zzbdVar.zzg.zza(i2).zza(zzwtVar.zzc);
            if (iZza < 0) {
                return zzG(zzbfVar, obj2, i2, iZza, zzlwVar.zzc, zzwtVar.zzd, false);
            }
            long jLongValue = zzlwVar.zzc;
            if (jLongValue == -9223372036854775807L) {
                Pair pairZzn = zzbfVar.zzn(this.zzb, zzbdVar, zzbdVar.zzc, -9223372036854775807L, Math.max(0L, j7));
                zzbfVar2 = zzbfVar;
                if (pairZzn == null) {
                    return null;
                }
                jLongValue = ((Long) pairZzn.second).longValue();
                j2 = -9223372036854775807L;
            } else {
                zzbfVar2 = zzbfVar;
                j2 = jLongValue;
            }
            zzK(zzbfVar2, obj2, i2);
            return zzH(zzbfVar2, obj2, Math.max(0L, jLongValue), j2, zzwtVar.zzd, false);
        }
        zzwt zzwtVar2 = zzlwVar.zza;
        Object obj3 = zzwtVar2.zza;
        int iZze = zzbfVar.zze(obj3);
        int i3 = this.zzf;
        boolean z2 = this.zzg;
        zzbe zzbeVar2 = this.zzb;
        zzbd zzbdVar2 = this.zza;
        long j8 = 0;
        int iZzl = zzbfVar.zzl(iZze, zzbdVar2, zzbeVar2, i3, z2);
        if (iZzl == -1) {
            return null;
        }
        int i4 = zzbfVar.zzd(iZzl, zzbdVar2, true).zzc;
        Object obj4 = zzbdVar2.zzb;
        obj4.getClass();
        long j9 = zzwtVar2.zzd;
        if (zzbfVar.zzb(i4, zzbeVar2, 0L).zzn == iZzl) {
            Pair pairZzn2 = zzbfVar.zzn(zzbeVar2, zzbdVar2, i4, -9223372036854775807L, Math.max(0L, j7));
            if (pairZzn2 == null) {
                return null;
            }
            Object obj5 = pairZzn2.first;
            long jLongValue2 = ((Long) pairZzn2.second).longValue();
            zzlv zzlvVarZzp = zzlvVar.zzp();
            if (zzlvVarZzp == null || !zzlvVarZzp.zzb.equals(obj5)) {
                long jZzC = zzC(obj5);
                if (jZzC == -1) {
                    jZzC = this.zze;
                    this.zze = 1 + jZzC;
                }
                j5 = jZzC;
            } else {
                j5 = zzlvVarZzp.zzg.zza.zzd;
            }
            zzbeVar = zzbeVar2;
            j3 = jLongValue2;
            obj = obj5;
            j4 = j5;
            j8 = -9223372036854775807L;
        } else {
            zzbeVar = zzbeVar2;
            obj = obj4;
            j3 = 0;
            j4 = j9;
        }
        zzwt zzwtVarZzA = zzA(zzbfVar, obj, j3, j4, zzbeVar, zzbdVar2);
        long j10 = j3;
        if (j8 != -9223372036854775807L && zzlwVar.zzc != -9223372036854775807L) {
            zzbfVar.zzo(obj3, zzbdVar2).zzb();
            int i5 = zzbdVar2.zzg.zzd;
        }
        return zzF(zzbfVar, zzwtVarZzA, j8, j10);
    }

    private final zzlw zzF(zzbf zzbfVar, zzwt zzwtVar, long j, long j2) {
        Object obj = zzwtVar.zza;
        zzbfVar.zzo(obj, this.zza);
        return zzwtVar.zzb() ? zzG(zzbfVar, obj, zzwtVar.zzb, zzwtVar.zzc, j, zzwtVar.zzd, false) : zzH(zzbfVar, obj, j2, j, zzwtVar.zzd, false);
    }

    private final zzlw zzG(zzbf zzbfVar, Object obj, int i, int i2, long j, long j2, boolean z) {
        zzwt zzwtVar = new zzwt(obj, i, i2, j2);
        Object obj2 = zzwtVar.zza;
        int i3 = zzwtVar.zzb;
        int i4 = zzwtVar.zzc;
        zzbd zzbdVar = this.zza;
        long jZzh = zzbfVar.zzo(obj2, zzbdVar).zzh(i3, i4);
        if (i2 == zzbdVar.zzd(i)) {
            zzbdVar.zzj();
        }
        zzbdVar.zzk(i3);
        long jMax = 0;
        if (jZzh != -9223372036854775807L && jZzh <= 0) {
            jMax = Math.max(0L, (-1) + jZzh);
        }
        return new zzlw(zzwtVar, jMax, j, -9223372036854775807L, jZzh, false, false, false, false, false);
    }

    private final zzlw zzH(zzbf zzbfVar, Object obj, long j, long j2, long j3, boolean z) {
        long j4;
        long j5;
        long j6;
        long jMax = j;
        zzbd zzbdVar = this.zza;
        zzbfVar.zzo(obj, zzbdVar);
        int iZzf = zzbdVar.zzf(jMax);
        if (iZzf == -1) {
            zzbdVar.zzb();
        } else {
            zzbdVar.zzk(iZzf);
        }
        zzwt zzwtVar = new zzwt(obj, j3, iZzf);
        boolean zZzL = zzL(zzwtVar);
        boolean zZzI = zzI(zzbfVar, zzwtVar);
        boolean zZzJ = zzJ(zzbfVar, zzwtVar, zZzL);
        if (iZzf != -1) {
            zzbdVar.zzk(iZzf);
        }
        if (iZzf != -1) {
            zzbdVar.zzi(iZzf);
        }
        if (iZzf != -1) {
            zzbdVar.zzc(iZzf);
            j4 = 0;
        } else {
            j4 = -9223372036854775807L;
        }
        if (j4 != -9223372036854775807L) {
            j6 = j4;
            j5 = j6;
        } else {
            j5 = zzbdVar.zzd;
            j6 = -9223372036854775807L;
        }
        if (j5 != -9223372036854775807L && jMax >= j5) {
            jMax = Math.max(0L, j5 - 1);
        }
        return new zzlw(zzwtVar, jMax, j2, j6, j5, false, false, zZzL, zZzI, zZzJ);
    }

    private final boolean zzI(zzbf zzbfVar, zzwt zzwtVar) {
        if (!zzL(zzwtVar)) {
            return false;
        }
        Object obj = zzwtVar.zza;
        return zzbfVar.zzb(zzbfVar.zzo(obj, this.zza).zzc, this.zzb, 0L).zzo == zzbfVar.zze(obj);
    }

    private final boolean zzJ(zzbf zzbfVar, zzwt zzwtVar, boolean z) {
        int iZze = zzbfVar.zze(zzwtVar.zza);
        zzbd zzbdVar = this.zza;
        int i = zzbfVar.zzd(iZze, zzbdVar, false).zzc;
        zzbe zzbeVar = this.zzb;
        return !zzbfVar.zzb(i, zzbeVar, 0L).zzi && zzbfVar.zzl(iZze, zzbdVar, zzbeVar, this.zzf, this.zzg) == -1 && z;
    }

    private final long zzK(zzbf zzbfVar, Object obj, int i) {
        zzbd zzbdVar = this.zza;
        zzbfVar.zzo(obj, zzbdVar);
        zzbdVar.zzc(i);
        long j = zzbdVar.zzg.zza(i).zzi;
        return 0L;
    }

    private static final boolean zzL(zzwt zzwtVar) {
        return !zzwtVar.zzb() && zzwtVar.zze == -1;
    }

    public final int zza(zzbf zzbfVar, int i) {
        this.zzf = i;
        return zzD(zzbfVar);
    }

    public final int zzb(zzbf zzbfVar, boolean z) {
        this.zzg = z;
        return zzD(zzbfVar);
    }

    public final void zzc(zzbf zzbfVar, zzjn zzjnVar) {
        this.zzh = zzjnVar;
        long j = zzjnVar.zzb;
        zzj();
    }

    public final boolean zzd(zzwr zzwrVar) {
        zzlv zzlvVar = this.zzl;
        return zzlvVar != null && zzlvVar.zza == zzwrVar;
    }

    public final boolean zze(zzwr zzwrVar) {
        zzlv zzlvVar = this.zzm;
        return zzlvVar != null && zzlvVar.zza == zzwrVar;
    }

    public final void zzf(long j) {
        zzlv zzlvVar = this.zzl;
        if (zzlvVar != null) {
            zzlvVar.zzi(j);
        }
    }

    public final boolean zzg() {
        zzlv zzlvVar = this.zzl;
        if (zzlvVar != null) {
            return !zzlvVar.zzg.zzj && zzlvVar.zzd() && this.zzl.zzg.zze != -9223372036854775807L && this.zzn < 100;
        }
        return true;
    }

    public final zzlw zzh(long j, zzml zzmlVar) {
        zzlv zzlvVar = this.zzl;
        return zzlvVar == null ? zzF(zzmlVar.zza, zzmlVar.zzb, zzmlVar.zzc, zzmlVar.zzs) : zzE(zzmlVar.zza, zzlvVar, j);
    }

    public final void zzj() {
        if (this.zzq.isEmpty()) {
            return;
        }
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < this.zzq.size(); i++) {
            ((zzlv) this.zzq.get(i)).zzn();
        }
        this.zzq = arrayList;
        this.zzm = null;
        zzt();
    }

    public final zzlv zzk() {
        return this.zzl;
    }

    public final zzlv zzl() {
        return this.zzm;
    }

    public final zzlv zzm() {
        return this.zzi;
    }

    public final zzlv zzn() {
        return this.zzj;
    }

    public final zzlv zzo() {
        return this.zzk;
    }

    public final zzlv zzp() {
        zzlv zzlvVar = this.zzk;
        zzlv zzlvVar2 = this.zzj;
        if (zzlvVar == zzlvVar2) {
            zzlvVar2.getClass();
            this.zzk = zzlvVar2.zzp();
        }
        zzlvVar2.getClass();
        this.zzj = zzlvVar2.zzp();
        zzB();
        zzlv zzlvVar3 = this.zzj;
        zzlvVar3.getClass();
        return zzlvVar3;
    }

    public final zzlv zzq() {
        zzlv zzlvVar = this.zzk;
        zzlvVar.getClass();
        this.zzk = zzlvVar.zzp();
        zzB();
        zzlv zzlvVar2 = this.zzk;
        zzlvVar2.getClass();
        return zzlvVar2;
    }

    public final zzlv zzr() {
        zzlv zzlvVar = this.zzi;
        if (zzlvVar == null) {
            return null;
        }
        if (zzlvVar == this.zzj) {
            this.zzj = zzlvVar.zzp();
        }
        if (zzlvVar == this.zzk) {
            this.zzk = zzlvVar.zzp();
        }
        zzlvVar.zzn();
        int i = this.zzn - 1;
        this.zzn = i;
        if (i == 0) {
            this.zzl = null;
            zzlv zzlvVar2 = this.zzi;
            this.zzo = zzlvVar2.zzb;
            this.zzp = zzlvVar2.zzg.zza.zzd;
        }
        this.zzi = this.zzi.zzp();
        zzB();
        return this.zzi;
    }

    public final void zzt() {
        zzlv zzlvVar = this.zzm;
        if (zzlvVar == null || zzlvVar.zze()) {
            this.zzm = null;
            for (int i = 0; i < this.zzq.size(); i++) {
                zzlv zzlvVar2 = (zzlv) this.zzq.get(i);
                if (!zzlvVar2.zze()) {
                    this.zzm = zzlvVar2;
                    return;
                }
            }
        }
    }

    public final zzlv zzu(zzwr zzwrVar) {
        for (int i = 0; i < this.zzq.size(); i++) {
            zzlv zzlvVar = (zzlv) this.zzq.get(i);
            if (zzlvVar.zza == zzwrVar) {
                return zzlvVar;
            }
        }
        return null;
    }

    public final void zzv() {
        if (this.zzn == 0) {
            return;
        }
        zzlv zzlvVarZzp = this.zzi;
        zzlvVarZzp.getClass();
        this.zzo = zzlvVarZzp.zzb;
        this.zzp = zzlvVarZzp.zzg.zza.zzd;
        while (zzlvVarZzp != null) {
            zzlvVarZzp.zzn();
            zzlvVarZzp = zzlvVarZzp.zzp();
        }
        this.zzi = null;
        this.zzl = null;
        this.zzj = null;
        this.zzk = null;
        this.zzn = 0;
        zzB();
    }

    /* JADX WARN: Code duplicated, block: B:28:0x006c  */
    public final int zzw(zzbf zzbfVar, long j, long j2, long j3) {
        zzlw zzlwVarZzx;
        boolean z;
        zzlv zzlvVarZzp = this.zzi;
        zzlv zzlvVar = null;
        while (true) {
            int i = 0;
            if (zzlvVarZzp == null) {
                return 0;
            }
            zzlw zzlwVar = zzlvVarZzp.zzg;
            if (zzlvVar == null) {
                zzlwVarZzx = zzx(zzbfVar, zzlwVar);
            } else {
                zzlw zzlwVarZzE = zzE(zzbfVar, zzlvVar, j);
                if (zzlwVarZzE == null || zzlwVar.zzb != zzlwVarZzE.zzb || !zzlwVar.zza.equals(zzlwVarZzE.zza)) {
                    return zzs(zzlvVar);
                }
                zzlwVarZzx = zzlwVarZzE;
            }
            zzlvVarZzp.zzg = zzlwVarZzx.zzb(zzlwVar.zzc);
            long j4 = zzlwVar.zze;
            long j5 = zzlwVarZzx.zze;
            if (j4 != j5) {
                zzlvVarZzp.zzs();
                long jZza = j5 == -9223372036854775807L ? Long.MAX_VALUE : j5 + zzlvVarZzp.zza();
                if (zzlvVarZzp == this.zzj) {
                    boolean z2 = zzlvVarZzp.zzg.zzg;
                    if (j2 == Long.MIN_VALUE || j2 >= jZza) {
                        z = true;
                    } else {
                        z = false;
                    }
                } else {
                    z = false;
                }
                boolean z3 = zzlvVarZzp == this.zzk && (j3 == Long.MIN_VALUE || j3 >= jZza);
                int iZzs = zzs(zzlvVarZzp);
                if (iZzs != 0) {
                    return iZzs;
                }
                if (j4 == -9223372036854775807L) {
                    long j6 = zzlwVar.zzd;
                    j4 = -9223372036854775807L;
                }
                if (z && j4 != -9223372036854775807L) {
                    i = 1;
                }
                return z3 ? i | 2 : i;
            }
            zzlvVar = zzlvVarZzp;
            zzlvVarZzp = zzlvVarZzp.zzp();
        }
    }

    /* JADX WARN: Code duplicated, block: B:19:0x0058  */
    /* JADX WARN: Code duplicated, block: B:20:0x005e  */
    /* JADX WARN: Code duplicated, block: B:22:0x0062  */
    public final zzlw zzx(zzbf zzbfVar, zzlw zzlwVar) {
        long j;
        long jZzh;
        long j2;
        long j3;
        int i;
        int i2;
        zzwt zzwtVar = zzlwVar.zza;
        boolean zZzL = zzL(zzwtVar);
        boolean zZzI = zzI(zzbfVar, zzwtVar);
        boolean zZzJ = zzJ(zzbfVar, zzwtVar, zZzL);
        Object obj = zzwtVar.zza;
        zzbd zzbdVar = this.zza;
        zzbfVar.zzo(obj, zzbdVar);
        if (zzwtVar.zzb() || (i2 = zzwtVar.zze) == -1) {
            j = -9223372036854775807L;
        } else {
            zzbdVar.zzc(i2);
            j = 0;
        }
        if (!zzwtVar.zzb()) {
            if (j != -9223372036854775807L) {
                j2 = 0;
                j3 = 0;
            } else {
                jZzh = zzbdVar.zzd;
            }
            if (zzwtVar.zzb()) {
                zzbdVar.zzk(zzwtVar.zzb);
            } else {
                i = zzwtVar.zze;
                if (i != -1) {
                    zzbdVar.zzk(i);
                }
            }
            long j4 = zzlwVar.zzb;
            long j5 = zzlwVar.zzc;
            boolean z = zzlwVar.zzf;
            return new zzlw(zzwtVar, j4, j5, j3, j2, false, false, zZzL, zZzI, zZzJ);
        }
        jZzh = zzbdVar.zzh(zzwtVar.zzb, zzwtVar.zzc);
        j2 = jZzh;
        j3 = j;
        if (zzwtVar.zzb()) {
            zzbdVar.zzk(zzwtVar.zzb);
        } else {
            i = zzwtVar.zze;
            if (i != -1) {
                zzbdVar.zzk(i);
            }
        }
        long j6 = zzlwVar.zzb;
        long j7 = zzlwVar.zzc;
        boolean z2 = zzlwVar.zzf;
        return new zzlw(zzwtVar, j6, j7, j3, j2, false, false, zZzL, zZzI, zZzJ);
    }

    public final zzwt zzy(zzbf zzbfVar, Object obj, long j) {
        long jZzC;
        int iZze;
        zzbd zzbdVar = this.zza;
        int i = zzbfVar.zzo(obj, zzbdVar).zzc;
        Object obj2 = this.zzo;
        if (obj2 == null || (iZze = zzbfVar.zze(obj2)) == -1 || zzbfVar.zzd(iZze, zzbdVar, false).zzc != i) {
            zzlv zzlvVarZzp = this.zzi;
            while (true) {
                if (zzlvVarZzp == null) {
                    zzlv zzlvVarZzp2 = this.zzi;
                    while (true) {
                        if (zzlvVarZzp2 == null) {
                            jZzC = zzC(obj);
                            if (jZzC != -1) {
                                break;
                            }
                            jZzC = this.zze;
                            this.zze = 1 + jZzC;
                            if (this.zzi != null) {
                                break;
                            }
                            this.zzo = obj;
                            this.zzp = jZzC;
                            break;
                        }
                        int iZze2 = zzbfVar.zze(zzlvVarZzp2.zzb);
                        if (iZze2 != -1 && zzbfVar.zzd(iZze2, zzbdVar, false).zzc == i) {
                            jZzC = zzlvVarZzp2.zzg.zza.zzd;
                            break;
                        }
                        zzlvVarZzp2 = zzlvVarZzp2.zzp();
                    }
                } else {
                    if (zzlvVarZzp.zzb.equals(obj)) {
                        jZzC = zzlvVarZzp.zzg.zza.zzd;
                        break;
                    }
                    zzlvVarZzp = zzlvVarZzp.zzp();
                }
            }
        } else {
            jZzC = this.zzp;
        }
        long j2 = jZzC;
        zzbfVar.zzo(obj, zzbdVar);
        int i2 = zzbdVar.zzc;
        zzbe zzbeVar = this.zzb;
        zzbfVar.zzb(i2, zzbeVar, 0L);
        Object obj3 = obj;
        for (int iZze3 = zzbfVar.zze(obj); iZze3 >= zzbeVar.zzn; iZze3--) {
            zzbfVar.zzd(iZze3, zzbdVar, true);
            zzbdVar.zzb();
            if (zzbdVar.zze(zzbdVar.zzd) != -1) {
                Object obj4 = zzbdVar.zzb;
                obj4.getClass();
                obj3 = obj4;
            }
        }
        return zzA(zzbfVar, obj3, j, j2, zzbeVar, zzbdVar);
    }

    final /* synthetic */ void zzz(zzgvj zzgvjVar, zzwt zzwtVar) {
        this.zzc.zzz(zzgvjVar.zzi(), zzwtVar);
    }

    public final zzlv zzi(zzlw zzlwVar) {
        zzlv zzlvVarZza;
        zzlv zzlvVar = this.zzl;
        long jZza = zzlvVar == null ? MediaPeriodQueue.INITIAL_RENDERER_POSITION_OFFSET_US : (zzlvVar.zza() + zzlvVar.zzg.zze) - zzlwVar.zzb;
        int i = 0;
        while (true) {
            if (i >= this.zzq.size()) {
                zzlvVarZza = null;
                break;
            }
            zzlw zzlwVar2 = ((zzlv) this.zzq.get(i)).zzg;
            long j = zzlwVar2.zze;
            long j2 = zzlwVar.zze;
            if ((j == -9223372036854775807L || j == j2) && zzlwVar2.zzb == zzlwVar.zzb && zzlwVar2.zza.equals(zzlwVar.zza)) {
                zzlvVarZza = (zzlv) this.zzq.remove(i);
                break;
            }
            i++;
        }
        if (zzlvVarZza == null) {
            zzlvVarZza = this.zzr.zza(zzlwVar, jZza);
        } else {
            zzlvVarZza.zzg = zzlwVar;
            zzlvVarZza.zzb(jZza);
        }
        zzlv zzlvVar2 = this.zzl;
        if (zzlvVar2 != null) {
            zzlvVar2.zzo(zzlvVarZza);
        } else {
            this.zzi = zzlvVarZza;
            this.zzj = zzlvVarZza;
            this.zzk = zzlvVarZza;
        }
        this.zzo = null;
        this.zzl = zzlvVarZza;
        this.zzn++;
        zzB();
        return zzlvVarZza;
    }

    public final int zzs(zzlv zzlvVar) {
        zzlvVar.getClass();
        int i = 0;
        if (zzlvVar.equals(this.zzl)) {
            return 0;
        }
        this.zzl = zzlvVar;
        while (zzlvVar.zzp() != null) {
            zzlvVar = zzlvVar.zzp();
            zzlvVar.getClass();
            if (zzlvVar == this.zzj) {
                zzlv zzlvVar2 = this.zzi;
                this.zzj = zzlvVar2;
                this.zzk = zzlvVar2;
                i = 3;
            }
            if (zzlvVar == this.zzk) {
                this.zzk = this.zzj;
                i |= 2;
            }
            zzlvVar.zzn();
            this.zzn--;
        }
        zzlv zzlvVar3 = this.zzl;
        zzlvVar3.getClass();
        zzlvVar3.zzo(null);
        zzB();
        return i;
    }
}
