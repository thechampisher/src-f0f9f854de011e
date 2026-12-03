package com.google.android.gms.internal.ads;

import android.content.Context;
import android.media.MediaFormat;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.os.SystemClock;
import android.os.Trace;
import android.util.Pair;
import androidx.media3.common.PlaybackException;
import androidx.media3.exoplayer.MediaPeriodQueue;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzln implements Handler.Callback, zzwq, zzaar, zzmj, zzja, zzmn, zzcc, zzacz {
    private static final long zza = zzfk.zzp(10000);
    private final boolean zzA;
    private zznb zzB;
    private boolean zzD;
    private boolean zzE;
    private zzlm zzF;
    private int zzG;
    private zzml zzH;
    private zzlk zzI;
    private boolean zzJ;
    private boolean zzL;
    private boolean zzM;
    private boolean zzO;
    private boolean zzR;
    private int zzS;
    private zzlm zzT;
    private long zzU;
    private long zzV;
    private int zzW;
    private boolean zzX;
    private zzjd zzY;
    private zzjn zzaa;
    private boolean zzac;
    private final zziw zzae;
    private final zzmx[] zzb;
    private final zzmv[] zzc;
    private final boolean[] zzd;
    private final zzaas zze;
    private final zzaat zzf;
    private final zzlr zzg;
    private final zzabb zzh;
    private final zzdy zzi;
    private final zzmm zzj;
    private final Looper zzk;
    private final zzbe zzl;
    private final zzbd zzm;
    private final long zzn;
    private final zzjb zzo;
    private final ArrayList zzp;
    private final zzdo zzq;
    private final zzll zzr;
    private final zzly zzs;
    private final zzmk zzt;
    private final long zzu;
    private final zzpy zzv;
    private final zznf zzw;
    private final zzdy zzx;
    private final boolean zzy;
    private final zzcd zzz;
    private long zzab = -9223372036854775807L;
    private int zzP = 0;
    private boolean zzQ = false;
    private boolean zzK = false;
    private float zzad = 1.0f;
    private zzna zzC = zzna.zza;
    private long zzZ = -9223372036854775807L;
    private long zzN = -9223372036854775807L;

    public zzln(Context context, zzmt[] zzmtVarArr, zzmt[] zzmtVarArr2, zzaas zzaasVar, zzaat zzaatVar, zzlr zzlrVar, zzabb zzabbVar, int i, boolean z, zznf zznfVar, zznb zznbVar, zziw zziwVar, long j, boolean z2, boolean z3, Looper looper, zzdo zzdoVar, zzll zzllVar, zzpy zzpyVar, zzmm zzmmVar, zzjn zzjnVar, final zzacz zzaczVar, boolean z4) {
        this.zzr = zzllVar;
        this.zze = zzaasVar;
        this.zzf = zzaatVar;
        this.zzg = zzlrVar;
        this.zzh = zzabbVar;
        int i2 = 0;
        this.zzB = zznbVar;
        this.zzae = zziwVar;
        this.zzu = j;
        this.zzq = zzdoVar;
        this.zzv = zzpyVar;
        this.zzaa = zzjnVar;
        this.zzw = zznfVar;
        this.zzA = z4;
        this.zzn = zzlrVar.zzf(zzpyVar);
        zzlrVar.zzg(zzpyVar);
        zzbf zzbfVar = zzbf.zza;
        this.zzH = zzml.zza(zzaatVar);
        this.zzI = new zzlk(this.zzH);
        int length = zzmtVarArr.length;
        this.zzc = new zzmv[2];
        this.zzd = new boolean[2];
        zzmu zzmuVarZzg = zzaasVar.zzg();
        this.zzb = new zzmx[2];
        boolean z5 = false;
        while (true) {
            int length2 = zzmtVarArr.length;
            if (i2 >= 2) {
                this.zzy = z5;
                this.zzo = new zzjb(this, zzdoVar);
                this.zzp = new ArrayList();
                this.zzl = new zzbe();
                this.zzm = new zzbd();
                zzaasVar.zzr(this, zzabbVar);
                this.zzX = true;
                zzdy zzdyVarZzd = zzdoVar.zzd(looper, null);
                this.zzx = zzdyVarZzd;
                this.zzs = new zzly(zznfVar, zzdyVarZzd, new zzlg(this), zzjnVar);
                this.zzt = new zzmk(this, zznfVar, zzdyVarZzd, zzpyVar);
                zzmm zzmmVar2 = new zzmm(null);
                this.zzj = zzmmVar2;
                Looper looperZza = zzmmVar2.zza();
                this.zzk = looperZza;
                zzdy zzdyVarZzd2 = zzdoVar.zzd(looperZza, this);
                this.zzi = zzdyVarZzd2;
                this.zzz = new zzcd(context, looperZza, this);
                zzdyVarZzd2.zzd(35, new zzacz() { // from class: com.google.android.gms.internal.ads.zzlc
                    @Override // com.google.android.gms.internal.ads.zzacz
                    public final /* synthetic */ void zzcS(long j2, long j3, zzv zzvVar, MediaFormat mediaFormat) {
                        this.zza.zzcS(j2, j3, zzvVar, mediaFormat);
                    }
                }).zza();
                return;
            }
            zzmtVarArr[i2].zzc(i2, zzpyVar, zzdoVar);
            this.zzc[i2] = zzmtVarArr[i2].zzb();
            this.zzc[i2].zzv(zzmuVarZzg);
            zzmt zzmtVar = zzmtVarArr2[i2];
            if (zzmtVar != null) {
                zzmtVar.zzc(i2, zzpyVar, zzdoVar);
                z5 = true;
            }
            this.zzb[i2] = new zzmx(zzmtVarArr[i2], zzmtVarArr2[i2], i2);
            i2++;
        }
    }

    private final void zzA(IOException iOException, int i) {
        zzly zzlyVar = this.zzs;
        zzjd zzjdVarZza = zzjd.zza(iOException, i);
        zzlv zzlvVarZzm = zzlyVar.zzm();
        if (zzlvVarZzm != null) {
            zzjdVarZza = zzjdVarZza.zzd(zzlvVarZzm.zzg.zza);
        }
        zzef.zzf("ExoPlayerImplInternal", "Playback error", zzjdVarZza);
        zzW(false, false);
        this.zzH = this.zzH.zzf(zzjdVarZza);
    }

    private final void zzB(int i) {
        zzml zzmlVar = this.zzH;
        if (zzmlVar.zze != i) {
            if (i != 2) {
                this.zzZ = -9223372036854775807L;
            }
            if (i != 3) {
                boolean z = zzmlVar.zzp;
            }
            this.zzH = this.zzH.zze(i);
        }
    }

    private final void zzC() {
        this.zzI.zzb(this.zzH);
        if (this.zzI.zzd()) {
            this.zzr.zza(this.zzI);
            this.zzI = new zzlk(this.zzH);
        }
    }

    private final void zzD(float f) throws zzjd {
        this.zzad = f;
        float fZza = f * this.zzz.zza();
        int i = 0;
        while (true) {
            zzmx[] zzmxVarArr = this.zzb;
            if (i >= 2) {
                return;
            }
            zzmxVarArr[i].zzL(fZza);
            i++;
        }
    }

    private final void zzE(boolean z, int i, boolean z2, int i2) throws zzjd {
        this.zzI.zza(z2 ? 1 : 0);
        zzG(z, i, i2);
    }

    private final void zzF() throws zzjd {
        zzml zzmlVar = this.zzH;
        zzG(zzmlVar.zzl, zzmlVar.zzn, zzmlVar.zzm);
    }

    private final void zzG(boolean z, int i, int i2) throws zzjd {
        zzH(z, this.zzz.zzc(z, this.zzH.zze), i, i2);
    }

    private final void zzH(boolean z, int i, int i2, int i3) throws zzjd {
        boolean z2;
        if (!z) {
            z2 = false;
        } else if (i != -1) {
            z2 = true;
        } else {
            i = -1;
            z2 = false;
        }
        if (i == -1) {
            i3 = 2;
        } else if (i3 == 2) {
            i3 = 1;
        }
        boolean z3 = this.zzD;
        if (i == 0) {
            i2 = 1;
        } else if (i2 == 1) {
            i2 = z3 ? 4 : 0;
        }
        zzml zzmlVar = this.zzH;
        if (zzmlVar.zzl == z2 && zzmlVar.zzn == i2 && zzmlVar.zzm == i3) {
            return;
        }
        this.zzH = zzmlVar.zzi(z2, i3, i2);
        zzaD(false, false);
        zzly zzlyVar = this.zzs;
        for (zzlv zzlvVarZzm = zzlyVar.zzm(); zzlvVarZzm != null; zzlvVarZzm = zzlvVarZzm.zzp()) {
            for (zzaal zzaalVar : zzlvVarZzm.zzr().zzc) {
            }
        }
        if (!zzay()) {
            zzK();
            zzL();
            boolean z4 = this.zzH.zzp;
            zzlyVar.zzf(this.zzU);
            return;
        }
        int i4 = this.zzH.zze;
        if (i4 == 3) {
            this.zzo.zza();
            zzJ();
            this.zzi.zzh(2);
        } else if (i4 == 2) {
            this.zzi.zzh(2);
        }
    }

    private final void zzI(boolean z) throws zzjd {
        zzwt zzwtVar = this.zzs.zzm().zzg.zza;
        long jZzT = zzT(zzwtVar, this.zzH.zzs, true, false);
        if (jZzT != this.zzH.zzs) {
            zzml zzmlVar = this.zzH;
            this.zzH = zzap(zzwtVar, jZzT, zzmlVar.zzc, zzmlVar.zzd, z, 5);
        }
    }

    private final void zzJ() throws zzjd {
        zzlv zzlvVarZzm = this.zzs.zzm();
        if (zzlvVarZzm == null) {
            return;
        }
        zzaat zzaatVarZzr = zzlvVarZzm.zzr();
        int i = 0;
        while (true) {
            zzmx[] zzmxVarArr = this.zzb;
            if (i >= 2) {
                return;
            }
            if (zzaatVarZzr.zza(i)) {
                zzmxVarArr[i].zzv();
            }
            i++;
        }
    }

    private final void zzK() throws zzjd {
        this.zzo.zzb();
        int i = 0;
        while (true) {
            zzmx[] zzmxVarArr = this.zzb;
            if (i >= 2) {
                return;
            }
            zzmxVarArr[i].zzw();
            i++;
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:62:0x00a9, code lost:
    
        r13 = null;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private final void zzL() throws com.google.android.gms.internal.ads.zzjd {
        /*
            Method dump skipped, instruction units count: 370
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.google.android.gms.internal.ads.zzln.zzL():void");
    }

    private final void zzM(zzav zzavVar) {
        this.zzi.zzk(16);
        this.zzo.zzi(zzavVar);
    }

    private final void zzN(final int i, final boolean z) {
        boolean[] zArr = this.zzd;
        if (zArr[i] != z) {
            zArr[i] = z;
            this.zzx.zzm(new Runnable() { // from class: com.google.android.gms.internal.ads.zzld
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzu(i, z);
                }
            });
        }
    }

    private final long zzO(zzbf zzbfVar, Object obj, long j) {
        int i = zzbfVar.zzo(obj, this.zzm).zzc;
        zzbe zzbeVar = this.zzl;
        zzbfVar.zzb(i, zzbeVar, 0L);
        if (zzbeVar.zzf == -9223372036854775807L || !zzbeVar.zzb() || !zzbeVar.zzi) {
            return -9223372036854775807L;
        }
        long j2 = zzbeVar.zzg;
        String str = zzfk.zza;
        return zzfk.zzq((j2 == -9223372036854775807L ? System.currentTimeMillis() : j2 + SystemClock.elapsedRealtime()) - zzbeVar.zzf) - j;
    }

    private final boolean zzP(zzbf zzbfVar, zzwt zzwtVar) {
        if (!zzwtVar.zzb() && !zzbfVar.zzg()) {
            int i = zzbfVar.zzo(zzwtVar.zza, this.zzm).zzc;
            zzbe zzbeVar = this.zzl;
            zzbfVar.zzb(i, zzbeVar, 0L);
            if (zzbeVar.zzb() && zzbeVar.zzi && zzbeVar.zzf != -9223372036854775807L) {
                return true;
            }
        }
        return false;
    }

    private final void zzQ(long j) {
        long jMin = 1000;
        if (zzw()) {
            jMin = this.zzH.zze != 3 ? zza : 1000L;
            zzmx[] zzmxVarArr = this.zzb;
            for (int i = 0; i < 2; i++) {
                jMin = Math.min(jMin, zzfk.zzp(zzmxVarArr[i].zzk(this.zzU, this.zzV)));
            }
            if (this.zzH.zzj()) {
                zzly zzlyVar = this.zzs;
                zzlv zzlvVarZzp = zzlyVar.zzm() != null ? zzlyVar.zzm().zzp() : null;
                if (zzlvVarZzp != null) {
                    if (this.zzU + (zzfk.zzq(jMin) * this.zzH.zzo.zzb) >= zzlvVarZzp.zzc()) {
                        jMin = Math.min(jMin, zza);
                    }
                }
            }
        } else if (this.zzH.zze != 3 || zzay()) {
            jMin = zza;
        }
        this.zzi.zzj(2, j + jMin);
    }

    private final void zzR(zzlm zzlmVar) throws Throwable {
        long jLongValue;
        zzwt zzwtVarZzy;
        boolean z;
        boolean z2;
        long j;
        long j2;
        long j3;
        long j4;
        long jZzk;
        zzml zzmlVar;
        int i;
        if (this.zzE) {
            if (this.zzF != null) {
                this.zzG++;
                this.zzI.zza(1);
            }
            this.zzF = zzlmVar;
            return;
        }
        this.zzI.zza(1);
        zzbf zzbfVar = this.zzH.zza;
        int i2 = this.zzP;
        boolean z3 = this.zzQ;
        zzbe zzbeVar = this.zzl;
        zzbd zzbdVar = this.zzm;
        Pair pairZzaE = zzaE(zzbfVar, zzlmVar, true, i2, z3, zzbeVar, zzbdVar);
        long jMax = -9223372036854775807L;
        if (pairZzaE == null) {
            Pair pairZzY = zzY(this.zzH.zza);
            zzwt zzwtVar = (zzwt) pairZzY.first;
            jLongValue = ((Long) pairZzY.second).longValue();
            z = !this.zzH.zza.zzg();
            zzwtVarZzy = zzwtVar;
            jMax = -9223372036854775807L;
        } else {
            Object obj = pairZzaE.first;
            jLongValue = ((Long) pairZzaE.second).longValue();
            long j5 = zzlmVar.zzc;
            if (j5 != -9223372036854775807L) {
                jMax = jLongValue;
            }
            zzwtVarZzy = this.zzs.zzy(this.zzH.zza, obj, jLongValue);
            if (zzwtVarZzy.zzb()) {
                this.zzH.zza.zzo(zzwtVarZzy.zza, zzbdVar);
                int i3 = zzwtVarZzy.zzb;
                if (zzbdVar.zzd(i3) == zzwtVarZzy.zzc) {
                    zzbdVar.zzj();
                }
                zza zzaVarZza = zzbdVar.zzg.zza(i3);
                long j6 = zzaVarZza.zza;
                long j7 = zzaVarZza.zzi;
                jMax = Math.max(jMax, 0L);
                jLongValue = 0;
            } else if (j5 != -9223372036854775807L) {
                z = false;
            }
            z = true;
        }
        try {
            if (this.zzH.zza.zzg()) {
                this.zzT = zzlmVar;
            } else if (pairZzaE == null) {
                if (this.zzH.zze != 1) {
                    zzB(4);
                }
                zzX(false, true, false, true);
            } else {
                if (zzwtVarZzy.equals(this.zzH.zzb)) {
                    zzlv zzlvVarZzm = this.zzs.zzm();
                    if (zzlvVarZzm == null || !zzlvVarZzm.zze || jLongValue == 0) {
                        jZzk = jLongValue;
                    } else {
                        zzwr zzwrVar = zzlvVarZzm.zza;
                        long j8 = zzbeVar.zzm;
                        if (this.zzD && j8 != jMax) {
                            Double d = this.zzC.zzc;
                        }
                        jZzk = zzwrVar.zzk(jLongValue, this.zzB);
                    }
                    long j9 = jZzk;
                    if (zzfk.zzp(jZzk) == zzfk.zzp(this.zzH.zzs) && ((i = (zzmlVar = this.zzH).zze) == 2 || i == 3)) {
                        jLongValue = zzmlVar.zzs;
                    } else {
                        j2 = j9;
                    }
                } else {
                    j2 = jLongValue;
                }
                if (this.zzD) {
                    zzmx[] zzmxVarArr = this.zzb;
                    for (int i4 = 0; i4 < 2; i4++) {
                        zzmx zzmxVar = zzmxVarArr[i4];
                        if (zzmxVar.zzM() && zzmxVar.zze() == 2) {
                            this.zzE = true;
                            break;
                        }
                    }
                }
                long jZzS = zzS(zzwtVarZzy, j2, this.zzH.zze == 4);
                z2 = (jLongValue != jZzS) | z;
                try {
                    zzml zzmlVar2 = this.zzH;
                    zzwt zzwtVar2 = zzwtVarZzy;
                    try {
                        zzbf zzbfVar2 = zzmlVar2.zza;
                        long j10 = jMax;
                        try {
                            zzag(zzbfVar2, zzwtVar2, zzbfVar2, zzmlVar2.zzb, j10, true);
                            zzwtVarZzy = zzwtVar2;
                            j3 = j10;
                            j4 = jZzS;
                            this.zzH = zzap(zzwtVarZzy, j4, j3, j4, z2, 2);
                        } catch (Throwable th) {
                            th = th;
                            zzwtVarZzy = zzwtVar2;
                            jMax = j10;
                            j = jZzS;
                            this.zzH = zzap(zzwtVarZzy, j, jMax, j, z2, 2);
                            throw th;
                        }
                    } catch (Throwable th2) {
                        th = th2;
                        zzwtVarZzy = zzwtVar2;
                    }
                } catch (Throwable th3) {
                    th = th3;
                }
            }
            z2 = z;
            j3 = jMax;
            j4 = jLongValue;
            this.zzH = zzap(zzwtVarZzy, j4, j3, j4, z2, 2);
        } catch (Throwable th4) {
            th = th4;
            z2 = z;
            j = jLongValue;
        }
    }

    private final long zzS(zzwt zzwtVar, long j, boolean z) throws zzjd {
        zzly zzlyVar = this.zzs;
        return zzT(zzwtVar, j, zzlyVar.zzm() != zzlyVar.zzn(), z);
    }

    /* JADX WARN: Code duplicated, block: B:48:0x00cb  */
    private final long zzT(zzwt zzwtVar, long j, boolean z, boolean z2) throws zzjd {
        zzK();
        boolean z3 = true;
        zzaD(false, true);
        if (z2 || this.zzH.zze == 3) {
            zzB(2);
        }
        zzly zzlyVar = this.zzs;
        zzlv zzlvVarZzm = zzlyVar.zzm();
        zzlv zzlvVarZzp = zzlvVarZzm;
        while (zzlvVarZzp != null && !zzwtVar.equals(zzlvVarZzp.zzg.zza)) {
            zzlvVarZzp = zzlvVarZzp.zzp();
        }
        if (z || zzlvVarZzm != zzlvVarZzp || (zzlvVarZzp != null && zzlvVarZzp.zza() + j < 0)) {
            zzaa();
            if (zzlvVarZzp != null) {
                while (zzlyVar.zzm() != zzlvVarZzp) {
                    zzlyVar.zzr();
                }
                zzlyVar.zzs(zzlvVarZzp);
                zzlvVarZzp.zzb(MediaPeriodQueue.INITIAL_RENDERER_POSITION_OFFSET_US);
                zzaq();
                zzlvVarZzp.zzh = true;
            }
        }
        zzab();
        if (zzlvVarZzp != null) {
            zzlyVar.zzs(zzlvVarZzp);
            if (!zzlvVarZzp.zze) {
                zzlvVarZzp.zzg = zzlvVarZzp.zzg.zza(j);
            } else if (zzlvVarZzp.zzf) {
                if (this.zzD) {
                    boolean z4 = this.zzC.zzi;
                    if (this.zzH.zza.zzg() || !zzlvVarZzp.zzg.zza.equals(this.zzH.zzb)) {
                        zzwr zzwrVar = zzlvVarZzp.zza;
                        j = zzwrVar.zzj(j);
                        zzwrVar.zzf(j - this.zzn, false);
                    } else {
                        long jZza = zzlvVarZzp.zza() + j;
                        zzmx[] zzmxVarArr = this.zzb;
                        boolean zZzF = true;
                        for (int i = 0; i < 2; i++) {
                            zzmx zzmxVar = zzmxVarArr[i];
                            if (zzmxVar.zzM()) {
                                zZzF &= zzmxVar.zzF(zzlvVarZzp, jZza);
                            }
                        }
                        if (zZzF) {
                            zzwr zzwrVar2 = zzlvVarZzp.zza;
                            long j2 = this.zzH.zzs;
                            zznb zznbVar = zznb.zzb;
                            if (zzwrVar2.zzk(j2, zznbVar) == zzwrVar2.zzk(j, zznbVar)) {
                                z3 = false;
                            } else {
                                zzwr zzwrVar3 = zzlvVarZzp.zza;
                                j = zzwrVar3.zzj(j);
                                zzwrVar3.zzf(j - this.zzn, false);
                            }
                        } else {
                            zzwr zzwrVar4 = zzlvVarZzp.zza;
                            j = zzwrVar4.zzj(j);
                            zzwrVar4.zzf(j - this.zzn, false);
                        }
                    }
                } else {
                    zzwr zzwrVar5 = zzlvVarZzp.zza;
                    j = zzwrVar5.zzj(j);
                    zzwrVar5.zzf(j - this.zzn, false);
                }
            }
            zzU(j, z3);
            zzan();
        } else {
            zzlyVar.zzv();
            zzU(j, true);
        }
        zzat(false);
        this.zzi.zzh(2);
        return j;
    }

    private final void zzU(long j, boolean z) throws zzjd {
        zzlv zzlvVarZzm = this.zzs.zzm();
        long jZza = j + (zzlvVarZzm == null ? MediaPeriodQueue.INITIAL_RENDERER_POSITION_OFFSET_US : zzlvVarZzm.zza());
        this.zzU = jZza;
        this.zzo.zzc(jZza);
        zzmx[] zzmxVarArr = this.zzb;
        for (int i = 0; i < 2; i++) {
            zzmxVarArr[i].zzE(zzlvVarZzm, this.zzU, z);
        }
        for (zzlv zzlvVarZzm2 = r0.zzm(); zzlvVarZzm2 != null; zzlvVarZzm2 = zzlvVarZzm2.zzp()) {
            for (zzaal zzaalVar : zzlvVarZzm2.zzr().zzc) {
            }
        }
    }

    private final void zzV() throws zzjd {
        int i = 0;
        while (true) {
            zzmx[] zzmxVarArr = this.zzb;
            if (i >= 2) {
                return;
            }
            zzmxVarArr[i].zzz(this.zzD ? this.zzC : null);
            i++;
        }
    }

    private final void zzW(boolean z, boolean z2) {
        zzX(z || !this.zzR, false, true, false);
        this.zzI.zza(z2 ? 1 : 0);
        this.zzg.zzc(this.zzv);
        this.zzz.zzc(this.zzH.zzl, 1);
        zzB(1);
    }

    /* JADX WARN: Code duplicated, block: B:32:0x009b A[PHI: r2 r7 r9
      0x009b: PHI (r2v2 com.google.android.gms.internal.ads.zzwt) = (r2v1 com.google.android.gms.internal.ads.zzwt), (r2v19 com.google.android.gms.internal.ads.zzwt) binds: [B:28:0x0073, B:30:0x0098] A[DONT_GENERATE, DONT_INLINE]
      0x009b: PHI (r7v3 long) = (r7v2 long), (r7v11 long) binds: [B:28:0x0073, B:30:0x0098] A[DONT_GENERATE, DONT_INLINE]
      0x009b: PHI (r9v2 long) = (r9v1 long), (r9v7 long) binds: [B:28:0x0073, B:30:0x0098] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:42:0x00e0 A[PHI: r3
      0x00e0: PHI (r3v3 com.google.android.gms.internal.ads.zzbf) = 
      (r3v2 com.google.android.gms.internal.ads.zzbf)
      (r3v2 com.google.android.gms.internal.ads.zzbf)
      (r3v6 com.google.android.gms.internal.ads.zzbf)
      (r3v6 com.google.android.gms.internal.ads.zzbf)
     binds: [B:34:0x00a9, B:36:0x00ad, B:38:0x00be, B:40:0x00d4] A[DONT_GENERATE, DONT_INLINE]] */
    private final void zzX(boolean z, boolean z2, boolean z3, boolean z4) {
        boolean z5;
        zzwt zzwtVar;
        zzbf zzbfVar;
        this.zzi.zzk(2);
        this.zzE = false;
        if (this.zzF != null) {
            this.zzI.zza(1);
            this.zzF = null;
        }
        this.zzY = null;
        zzaD(false, true);
        this.zzo.zzb();
        this.zzU = MediaPeriodQueue.INITIAL_RENDERER_POSITION_OFFSET_US;
        try {
            zzaa();
        } catch (zzjd | RuntimeException e) {
            zzef.zzf("ExoPlayerImplInternal", "Disable failed.", e);
        }
        if (z) {
            zzmx[] zzmxVarArr = this.zzb;
            for (int i = 0; i < 2; i++) {
                try {
                    zzmxVarArr[i].zzG();
                } catch (RuntimeException e2) {
                    zzef.zzf("ExoPlayerImplInternal", "Reset failed.", e2);
                }
            }
        }
        this.zzS = 0;
        zzml zzmlVar = this.zzH;
        zzwt zzwtVar2 = zzmlVar.zzb;
        long jLongValue = zzmlVar.zzs;
        long j = (this.zzH.zzb.zzb() || zzaC(this.zzH, this.zzm)) ? this.zzH.zzc : this.zzH.zzs;
        if (z2) {
            this.zzT = null;
            Pair pairZzY = zzY(this.zzH.zza);
            zzwtVar2 = (zzwt) pairZzY.first;
            jLongValue = ((Long) pairZzY.second).longValue();
            j = -9223372036854775807L;
            z5 = zzwtVar2.equals(this.zzH.zzb) ? false : true;
        }
        long j2 = jLongValue;
        long j3 = j;
        zzly zzlyVar = this.zzs;
        zzlyVar.zzv();
        this.zzO = false;
        zzbf zzbfVarZzx = this.zzH.zza;
        if (z3 && (zzbfVarZzx instanceof zzmr)) {
            zzbfVarZzx = ((zzmr) zzbfVarZzx).zzx(this.zzt.zzq());
            if (zzwtVar2.zzb != -1) {
                Object obj = zzwtVar2.zza;
                zzbd zzbdVar = this.zzm;
                zzbfVarZzx.zzo(obj, zzbdVar);
                zzbe zzbeVar = this.zzl;
                zzbfVarZzx.zzb(zzbdVar.zzc, zzbeVar, 0L);
                if (zzbeVar.zzb()) {
                    zzbfVar = zzbfVarZzx;
                    zzwtVar = new zzwt(obj, zzwtVar2.zzd);
                } else {
                    zzwtVar = zzwtVar2;
                    zzbfVar = zzbfVarZzx;
                }
            } else {
                zzwtVar = zzwtVar2;
                zzbfVar = zzbfVarZzx;
            }
        } else {
            zzwtVar = zzwtVar2;
            zzbfVar = zzbfVarZzx;
        }
        zzml zzmlVar2 = this.zzH;
        int i2 = zzmlVar2.zze;
        zzjd zzjdVar = z4 ? null : zzmlVar2.zzf;
        zzyw zzywVar = z5 ? zzyw.zza : zzmlVar2.zzh;
        zzaat zzaatVar = z5 ? this.zzf : this.zzH.zzi;
        List listZzi = z5 ? zzgvm.zzi() : this.zzH.zzj;
        zzml zzmlVar3 = this.zzH;
        this.zzH = new zzml(zzbfVar, zzwtVar, j3, j2, i2, zzjdVar, false, zzywVar, zzaatVar, listZzi, zzwtVar, zzmlVar3.zzl, zzmlVar3.zzm, zzmlVar3.zzn, zzmlVar3.zzo, j2, 0L, j2, 0L, false);
        if (z3) {
            zzlyVar.zzj();
            this.zzt.zzg();
        }
    }

    private final Pair zzY(zzbf zzbfVar) {
        long j = 0;
        if (zzbfVar.zzg()) {
            return Pair.create(zzml.zzb(), 0L);
        }
        int iZzk = zzbfVar.zzk(this.zzQ);
        zzbe zzbeVar = this.zzl;
        zzbd zzbdVar = this.zzm;
        Pair pairZzm = zzbfVar.zzm(zzbeVar, zzbdVar, iZzk, -9223372036854775807L);
        zzwt zzwtVarZzy = this.zzs.zzy(zzbfVar, pairZzm.first, 0L);
        long jLongValue = ((Long) pairZzm.second).longValue();
        if (zzwtVarZzy.zzb()) {
            zzbfVar.zzo(zzwtVarZzy.zza, zzbdVar);
            if (zzwtVarZzy.zzc == zzbdVar.zzd(zzwtVarZzy.zzb)) {
                zzbdVar.zzj();
            }
        } else {
            j = jLongValue;
        }
        return Pair.create(zzwtVarZzy, Long.valueOf(j));
    }

    private final void zzZ(zzbf zzbfVar, zzbf zzbfVar2) {
        if (zzbfVar.zzg() && zzbfVar2.zzg()) {
            return;
        }
        ArrayList arrayList = this.zzp;
        int size = arrayList.size() - 1;
        if (size < 0) {
            Collections.sort(arrayList);
            return;
        }
        zzlj zzljVar = (zzlj) arrayList.get(size);
        Object obj = zzljVar.zzb;
        zzmp zzmpVar = zzljVar.zza;
        String str = zzfk.zza;
        throw null;
    }

    private final boolean zzaA() {
        if (!this.zzy) {
            return false;
        }
        zzmx[] zzmxVarArr = this.zzb;
        for (int i = 0; i < 2; i++) {
            if (zzmxVarArr[i].zzc()) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: zzaB, reason: merged with bridge method [inline-methods] */
    public final boolean zzw() {
        if (!this.zzD) {
            return false;
        }
        boolean z = this.zzC.zzg;
        return true;
    }

    private static boolean zzaC(zzml zzmlVar, zzbd zzbdVar) {
        zzwt zzwtVar = zzmlVar.zzb;
        zzbf zzbfVar = zzmlVar.zza;
        return zzbfVar.zzg() || zzbfVar.zzo(zzwtVar.zza, zzbdVar).zzf;
    }

    private final void zzaD(boolean z, boolean z2) {
        this.zzM = z;
        long jElapsedRealtime = -9223372036854775807L;
        if (z && !z2) {
            jElapsedRealtime = SystemClock.elapsedRealtime();
        }
        this.zzN = jElapsedRealtime;
    }

    private static Pair zzaE(zzbf zzbfVar, zzlm zzlmVar, boolean z, int i, boolean z2, zzbe zzbeVar, zzbd zzbdVar) {
        zzbf zzbfVar2 = zzlmVar.zza;
        if (zzbfVar.zzg()) {
            return null;
        }
        boolean zZzg = zzbfVar2.zzg();
        zzbf zzbfVar3 = zzbfVar2;
        if (true == zZzg) {
            zzbfVar3 = zzbfVar;
        }
        try {
            Pair pairZzm = zzbfVar3.zzm(zzbeVar, zzbdVar, zzlmVar.zzb, zzlmVar.zzc);
            zzbf zzbfVar4 = zzbfVar3;
            if (!zzbfVar.equals(zzbfVar4)) {
                if (zzbfVar.zze(pairZzm.first) == -1) {
                    int iZzr = zzr(zzbeVar, zzbdVar, i, z2, pairZzm.first, zzbfVar4, zzbfVar);
                    if (iZzr != -1) {
                        return zzbfVar.zzm(zzbeVar, zzbdVar, iZzr, -9223372036854775807L);
                    }
                    return null;
                }
                if (zzbfVar4.zzo(pairZzm.first, zzbdVar).zzf && zzbfVar4.zzb(zzbdVar.zzc, zzbeVar, 0L).zzn == zzbfVar4.zze(pairZzm.first)) {
                    return zzbfVar.zzm(zzbeVar, zzbdVar, zzbfVar.zzo(pairZzm.first, zzbdVar).zzc, zzlmVar.zzc);
                }
            }
            return pairZzm;
        } catch (IndexOutOfBoundsException unused) {
        }
    }

    private static final void zzaF(zzmp zzmpVar) throws zzjd {
        zzmpVar.zzh();
        try {
            zzmpVar.zza().zzx(zzmpVar.zzc(), zzmpVar.zze());
        } finally {
            zzmpVar.zzi(true);
        }
    }

    private static final boolean zzaG(zzlv zzlvVar) {
        if (zzlvVar != null) {
            try {
                if (zzlvVar.zze) {
                    zzyl[] zzylVarArr = zzlvVar.zzc;
                    for (int i = 0; i < 2; i++) {
                        zzyl zzylVar = zzylVarArr[i];
                        if (zzylVar != null) {
                            zzylVar.zzc();
                        }
                    }
                } else {
                    zzlvVar.zza.zzc();
                }
                if (zzlvVar.zzg() != Long.MIN_VALUE) {
                    return true;
                }
            } catch (IOException unused) {
            }
        }
        return false;
    }

    private final void zzaa() throws zzjd {
        int i = 0;
        while (true) {
            zzmx[] zzmxVarArr = this.zzb;
            if (i >= 2) {
                this.zzab = -9223372036854775807L;
                return;
            }
            int iZzd = zzmxVarArr[i].zzd();
            zzmxVarArr[i].zzA(this.zzo);
            zzN(i, false);
            this.zzS -= iZzd;
            i++;
        }
    }

    private final void zzab() {
        if (this.zzy && zzaA()) {
            zzmx[] zzmxVarArr = this.zzb;
            for (int i = 0; i < 2; i++) {
                zzmx zzmxVar = zzmxVarArr[i];
                int iZzd = zzmxVar.zzd();
                zzmxVar.zzC(this.zzo);
                this.zzS -= iZzd - zzmxVar.zzd();
            }
            this.zzab = -9223372036854775807L;
        }
    }

    private final void zzac() throws zzjd {
        zzad();
        zzI(true);
    }

    private final void zzad() throws zzjd {
        zzaat zzaatVarZzk;
        zzaat zzaatVar;
        boolean z;
        zzln zzlnVar;
        int i;
        zzjb zzjbVar = this.zzo;
        float f = zzjbVar.zzj().zzb;
        zzly zzlyVar = this.zzs;
        zzlv zzlvVarZzm = zzlyVar.zzm();
        zzlv zzlvVarZzn = zzlyVar.zzn();
        zzaat zzaatVar2 = null;
        boolean z2 = true;
        loop0: while (true) {
            if (zzlvVarZzm == null || !zzlvVarZzm.zze) {
                return;
            }
            zzml zzmlVar = this.zzH;
            zzaatVarZzk = zzlvVarZzm.zzk(f, zzmlVar.zza, zzmlVar.zzl);
            zzaatVar = zzlvVarZzm == zzlyVar.zzm() ? zzaatVarZzk : zzaatVar2;
            zzaat zzaatVarZzr = zzlvVarZzm.zzr();
            z = false;
            if (zzaatVarZzr == null) {
                break;
            }
            zzaal[] zzaalVarArr = zzaatVarZzk.zzc;
            if (zzaatVarZzr.zzc.length != zzaalVarArr.length) {
                break;
            }
            for (int i2 = 0; i2 < zzaalVarArr.length; i2++) {
                if (!zzaatVarZzk.zzb(zzaatVarZzr, i2)) {
                    break loop0;
                }
            }
            if (zzlvVarZzm != zzlvVarZzn) {
                z = true;
            }
            z2 &= z;
            zzlvVarZzm = zzlvVarZzm.zzp();
            zzaatVar2 = zzaatVar;
        }
        if (z2) {
            zzlv zzlvVarZzm2 = zzlyVar.zzm();
            int iZzs = zzlyVar.zzs(zzlvVarZzm2) & 1;
            zzmx[] zzmxVarArr = this.zzb;
            boolean[] zArr = new boolean[2];
            zzaatVar.getClass();
            long jZzm = zzlvVarZzm2.zzm(zzaatVar, this.zzH.zzs, 1 == iZzs, zArr);
            zzml zzmlVar2 = this.zzH;
            if (zzmlVar2.zze != 4 && jZzm != zzmlVar2.zzs) {
                z = true;
            }
            zzml zzmlVar3 = this.zzH;
            i = 2;
            zzlnVar = this;
            zzlnVar.zzH = zzap(zzmlVar3.zzb, jZzm, zzmlVar3.zzc, zzmlVar3.zzd, z, 5);
            if (z) {
                zzlnVar.zzU(jZzm, true);
            }
            zzlnVar.zzab();
            boolean[] zArr2 = new boolean[2];
            for (int i3 = 0; i3 < 2; i3++) {
                int iZzd = zzmxVarArr[i3].zzd();
                zArr2[i3] = zzmxVarArr[i3].zzM();
                zzmxVarArr[i3].zzD(zzlvVarZzm2.zzc[i3], zzjbVar, zzlnVar.zzU, zArr[i3]);
                if (iZzd - zzmxVarArr[i3].zzd() > 0) {
                    zzlnVar.zzN(i3, false);
                }
                zzlnVar.zzS -= iZzd - zzmxVarArr[i3].zzd();
            }
            zzlnVar.zzar(zArr2, zzlnVar.zzU);
            zzlvVarZzm2.zzh = true;
        } else {
            zzlnVar = this;
            i = 2;
            zzlyVar.zzs(zzlvVarZzm);
            if (zzlvVarZzm.zze) {
                long jMax = Math.max(zzlvVarZzm.zzg.zzb, zzlnVar.zzU - zzlvVarZzm.zza());
                if (zzlnVar.zzy && zzlnVar.zzaA() && zzlyVar.zzo() == zzlvVarZzm) {
                    zzlnVar.zzab();
                }
                zzlvVarZzm.zzl(zzaatVarZzk, jMax, false);
            }
        }
        zzlnVar.zzat(true);
        if (zzlnVar.zzH.zze != 4) {
            zzlnVar.zzan();
            zzlnVar.zzL();
            zzlnVar.zzi.zzh(i);
        }
    }

    private final boolean zzae() {
        zzlv zzlvVarZzm = this.zzs.zzm();
        long j = zzlvVarZzm.zzg.zze;
        if (zzlvVarZzm.zze) {
            return j == -9223372036854775807L || this.zzH.zzs < j || !zzay();
        }
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:223:0x03b1  */
    /* JADX WARN: Code duplicated, block: B:224:0x03b4  */
    /* JADX WARN: Code duplicated, block: B:227:0x03c0  */
    /* JADX WARN: Code duplicated, block: B:229:0x03c8  */
    /* JADX WARN: Code duplicated, block: B:231:0x03d2 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:237:0x03e5  */
    /* JADX WARN: Code duplicated, block: B:239:0x03e8  */
    /* JADX WARN: Code duplicated, block: B:240:0x03ea  */
    /* JADX WARN: Code duplicated, block: B:243:0x03f6  */
    /* JADX WARN: Code duplicated, block: B:244:0x03f9  */
    /* JADX WARN: Code duplicated, block: B:248:0x041b  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r6v32 */
    /* JADX WARN: Type inference failed for: r6v33, types: [int] */
    /* JADX WARN: Type inference failed for: r6v42 */
    private final void zzaf(zzbf zzbfVar, boolean z) throws Throwable {
        long j;
        boolean zZzaC;
        zzbe zzbeVar;
        zzbf zzbfVar2;
        long j2;
        int i;
        long jMin;
        long jMax;
        boolean z2;
        boolean z3;
        int iZzk;
        boolean z4;
        boolean z5;
        long j3;
        long j4;
        long j5;
        zzwt zzwtVarZzb;
        long jZzS;
        boolean z6;
        boolean z7;
        boolean z8;
        int i2;
        Object obj;
        long jLongValue;
        int iZzk2;
        boolean z9;
        boolean z10;
        boolean z11;
        int i3;
        boolean z12;
        long j6;
        zzwt zzwtVar;
        Object obj2;
        boolean z13;
        long j7;
        int i4;
        zzml zzmlVar = this.zzH;
        zzlm zzlmVar = this.zzT;
        int i5 = this.zzP;
        boolean z14 = this.zzQ;
        if (zzbfVar.zzg()) {
            zzbfVar2 = zzbfVar;
            zzwtVarZzb = zzml.zzb();
            z6 = true;
            z8 = false;
            z7 = false;
            jZzS = 0;
            j = -9223372036854775807L;
            j4 = 0;
            j3 = -9223372036854775807L;
        } else {
            zzbd zzbdVar = this.zzm;
            zzwt zzwtVar2 = zzmlVar.zzb;
            j = -9223372036854775807L;
            Object obj3 = zzwtVar2.zza;
            zZzaC = zzaC(zzmlVar, zzbdVar);
            long j8 = (zzwtVar2.zzb() || zZzaC) ? zzmlVar.zzc : zzmlVar.zzs;
            zzbe zzbeVar2 = this.zzl;
            if (zzlmVar != null) {
                zzbfVar2 = zzbfVar;
                Pair pairZzaE = zzaE(zzbfVar2, zzlmVar, true, i5, z14, zzbeVar2, zzbdVar);
                if (pairZzaE == null) {
                    iZzk2 = zzbfVar2.zzk(z14);
                    obj = obj3;
                    jLongValue = j8;
                    z11 = true;
                    z10 = false;
                    z9 = false;
                } else {
                    if (zzlmVar.zzc == -9223372036854775807L) {
                        iZzk2 = zzbfVar2.zzo(pairZzaE.first, zzbdVar).zzc;
                        obj = obj3;
                        jLongValue = j8;
                        z9 = false;
                    } else {
                        obj = pairZzaE.first;
                        jLongValue = ((Long) pairZzaE.second).longValue();
                        iZzk2 = -1;
                        z9 = true;
                    }
                    z10 = zzmlVar.zze == 4;
                    z11 = false;
                }
                int i6 = iZzk2;
                obj3 = obj;
                zzbeVar = zzbeVar2;
                jMin = jLongValue;
                i = i6;
                boolean z15 = z9;
                z2 = z11;
                z5 = z10;
                z3 = z15;
                j2 = j8;
            } else {
                zzbeVar = zzbeVar2;
                zzbfVar2 = zzbfVar;
                zzbf zzbfVar3 = zzmlVar.zza;
                if (zzbfVar3.zzg()) {
                    iZzk = zzbfVar2.zzk(z14);
                } else {
                    if (zzbfVar2.zze(obj3) == -1) {
                        int iZzr = zzr(zzbeVar, zzbdVar, i5, z14, obj3, zzbfVar3, zzbfVar2);
                        zzbeVar = zzbeVar;
                        zzbfVar2 = zzbfVar2;
                        zzbdVar = zzbdVar;
                        obj3 = obj3;
                        if (iZzr == -1) {
                            iZzr = zzbfVar2.zzk(z14);
                            z4 = true;
                        } else {
                            z4 = false;
                        }
                        i = iZzr;
                        z2 = z4;
                        obj3 = obj3;
                        jMin = j8;
                        j2 = jMin;
                        z3 = false;
                    } else if (j8 == -9223372036854775807L) {
                        iZzk = zzbfVar2.zzo(obj3, zzbdVar).zzc;
                    } else if (zZzaC) {
                        zzbfVar3.zzo(obj3, zzbdVar);
                        if (zzbfVar3.zzb(zzbdVar.zzc, zzbeVar, 0L).zzn == zzbfVar3.zze(obj3)) {
                            Pair pairZzm = zzbfVar2.zzm(zzbeVar, zzbdVar, zzbfVar2.zzo(obj3, zzbdVar).zzc, j8);
                            j2 = j8;
                            obj3 = pairZzm.first;
                            jMax = ((Long) pairZzm.second).longValue();
                        } else {
                            j2 = j8;
                            if (zzbfVar2.zzo(obj3, zzbdVar).zzd != -9223372036854775807L) {
                                long j9 = zzbdVar.zzd - 1;
                                String str = zzfk.zza;
                                jMax = Math.max(0L, Math.min(j2, j9));
                            } else {
                                jMax = j2;
                            }
                            obj3 = obj3;
                        }
                        i = -1;
                        jMin = jMax;
                        z2 = false;
                        z3 = true;
                    } else {
                        j2 = j8;
                        i = -1;
                        jMin = j2;
                        z2 = false;
                        z3 = false;
                    }
                    z5 = false;
                }
                i = iZzk;
                jMin = j8;
                j2 = jMin;
                z2 = false;
                z3 = false;
                z5 = false;
            }
            if (i != -1) {
                Pair pairZzm2 = zzbfVar2.zzm(zzbeVar, zzbdVar, i, -9223372036854775807L);
                obj3 = pairZzm2.first;
                jMin = ((Long) pairZzm2.second).longValue();
                j3 = -9223372036854775807L;
            } else {
                j3 = jMin;
            }
            zzwt zzwtVarZzy = this.zzs.zzy(zzbfVar2, obj3, jMin);
            int i7 = zzwtVarZzy.zze;
            boolean z16 = i7 == -1 || ((i2 = zzwtVar2.zze) != -1 && i7 >= i2);
            boolean zEquals = obj3.equals(obj3);
            boolean z17 = zEquals && !zzwtVar2.zzb() && !zzwtVarZzy.zzb() && z16;
            zzbd zzbdVarZzo = zzbfVar2.zzo(obj3, zzbdVar);
            if (!zZzaC && j2 == j3 && obj3.equals(zzwtVarZzy.zza)) {
                if (zzwtVar2.zzb()) {
                    zzbdVarZzo.zzk(zzwtVar2.zzb);
                }
                if (zzwtVarZzy.zzb()) {
                    zzbdVarZzo.zzk(zzwtVarZzy.zzb);
                }
            }
            if (true == z17) {
                zzwtVarZzy = zzwtVar2;
            }
            if (zzwtVarZzy.zzb()) {
                if (zzwtVarZzy.equals(zzwtVar2)) {
                    j5 = zzmlVar.zzs;
                } else {
                    zzbfVar2.zzo(zzwtVarZzy.zza, zzbdVar);
                    if (zzwtVarZzy.zzc == zzbdVar.zzd(zzwtVarZzy.zzb)) {
                        zzbdVar.zzj();
                    }
                    j5 = 0;
                }
                j4 = 0;
            } else {
                if (zEquals && zzwtVar2.zzb()) {
                    zza zzaVarZza = zzbfVar2.zzo(obj3, zzbdVar).zzg.zza(zzwtVar2.zzb);
                    long j10 = zzaVarZza.zzi;
                    long j11 = zzmlVar.zzc;
                    if (j11 != -9223372036854775807L) {
                        long j12 = zzaVarZza.zza;
                        j4 = 0;
                        if (j11 >= 0) {
                        }
                    } else {
                        j4 = 0;
                    }
                    int i8 = zzaVarZza.zzb;
                    int i9 = zzwtVar2.zzc;
                    if (i8 > i9 && zzaVarZza.zze[i9] == 2) {
                        long j13 = zzbfVar2.zzo(obj3, zzbdVar).zzd;
                        if (j13 != -9223372036854775807L) {
                            jMin = Math.min(j13 - 1, jMin);
                        }
                        j3 = jMin;
                        j5 = j3;
                    }
                } else {
                    j4 = 0;
                }
                j5 = jMin;
            }
            zzwtVarZzb = zzwtVarZzy;
            jZzS = j5;
            z6 = z2;
            z7 = z3;
            z8 = z5;
        }
        boolean z18 = (this.zzH.zzb.equals(zzwtVarZzb) && jZzS == this.zzH.zzs) ? false : true;
        if (z6) {
            try {
                if (this.zzH.zze != 1) {
                    i3 = 4;
                    try {
                        zzB(4);
                    } catch (Throwable th) {
                        th = th;
                        i3 = 4;
                        zZzaC = false;
                        zzml zzmlVar2 = this.zzH;
                        zzbf zzbfVar4 = zzmlVar2.zza;
                        zzwt zzwtVar3 = zzmlVar2.zzb;
                        if (true != z7) {
                            j6 = j;
                        } else {
                            j6 = jZzS;
                        }
                        zzwtVar = zzwtVarZzb;
                        zzag(zzbfVar, zzwtVar, zzbfVar4, zzwtVar3, j6, false);
                        if (z18) {
                            zzml zzmlVar3 = this.zzH;
                            obj2 = zzmlVar3.zzb.zza;
                            zzbf zzbfVar5 = zzmlVar3.zza;
                            if (z18) {
                            }
                            if (z13) {
                                j7 = jZzS;
                            } else {
                                j7 = this.zzH.zzd;
                            }
                            if (zzbfVar.zze(obj2) == -1) {
                                i4 = i3;
                            } else {
                                i4 = 3;
                            }
                            this.zzH = zzap(zzwtVar, jZzS, j3, j7, z13, i4);
                        } else {
                            zzml zzmlVar4 = this.zzH;
                            obj2 = zzmlVar4.zzb.zza;
                            zzbf zzbfVar6 = zzmlVar4.zza;
                            if (z18) {
                            }
                            if (z13) {
                                j7 = jZzS;
                            } else {
                                j7 = this.zzH.zzd;
                            }
                            if (zzbfVar.zze(obj2) == -1) {
                                i4 = i3;
                            } else {
                                i4 = 3;
                            }
                            this.zzH = zzap(zzwtVar, jZzS, j3, j7, z13, i4);
                        }
                        zzak();
                        zzZ(zzbfVar, this.zzH.zza);
                        this.zzH = this.zzH.zzd(zzbfVar);
                        if (!zzbfVar.zzg()) {
                            this.zzT = null;
                        }
                        zzat(zZzaC);
                        this.zzi.zzh(2);
                        throw th;
                    }
                } else {
                    i3 = 4;
                }
                z12 = false;
                try {
                    zzX(false, false, false, true);
                } catch (Throwable th2) {
                    th = th2;
                    i3 = i3;
                    zZzaC = z12;
                    zzml zzmlVar5 = this.zzH;
                    zzbf zzbfVar7 = zzmlVar5.zza;
                    zzwt zzwtVar4 = zzmlVar5.zzb;
                    if (true != z7) {
                        j6 = j;
                    } else {
                        j6 = jZzS;
                    }
                    zzwtVar = zzwtVarZzb;
                    zzag(zzbfVar, zzwtVar, zzbfVar7, zzwtVar4, j6, false);
                    if (z18) {
                        zzml zzmlVar6 = this.zzH;
                        obj2 = zzmlVar6.zzb.zza;
                        zzbf zzbfVar8 = zzmlVar6.zza;
                        if (z18) {
                        }
                        if (z13) {
                            j7 = jZzS;
                        } else {
                            j7 = this.zzH.zzd;
                        }
                        if (zzbfVar.zze(obj2) == -1) {
                            i4 = i3;
                        } else {
                            i4 = 3;
                        }
                        this.zzH = zzap(zzwtVar, jZzS, j3, j7, z13, i4);
                    } else {
                        zzml zzmlVar7 = this.zzH;
                        obj2 = zzmlVar7.zzb.zza;
                        zzbf zzbfVar9 = zzmlVar7.zza;
                        if (z18) {
                        }
                        if (z13) {
                            j7 = jZzS;
                        } else {
                            j7 = this.zzH.zzd;
                        }
                        if (zzbfVar.zze(obj2) == -1) {
                            i4 = i3;
                        } else {
                            i4 = 3;
                        }
                        this.zzH = zzap(zzwtVar, jZzS, j3, j7, z13, i4);
                    }
                    zzak();
                    zzZ(zzbfVar, this.zzH.zza);
                    this.zzH = this.zzH.zzd(zzbfVar);
                    if (!zzbfVar.zzg()) {
                        this.zzT = null;
                    }
                    zzat(zZzaC);
                    this.zzi.zzh(2);
                    throw th;
                }
            } catch (Throwable th3) {
                th = th3;
                i3 = 4;
                z12 = false;
                i3 = i3;
                zZzaC = z12;
                zzml zzmlVar8 = this.zzH;
                zzbf zzbfVar10 = zzmlVar8.zza;
                zzwt zzwtVar5 = zzmlVar8.zzb;
                if (true != z7) {
                    j6 = j;
                } else {
                    j6 = jZzS;
                }
                zzwtVar = zzwtVarZzb;
                zzag(zzbfVar, zzwtVar, zzbfVar10, zzwtVar5, j6, false);
                if (z18) {
                    zzml zzmlVar9 = this.zzH;
                    obj2 = zzmlVar9.zzb.zza;
                    zzbf zzbfVar11 = zzmlVar9.zza;
                    if (z18) {
                    }
                    if (z13) {
                        j7 = jZzS;
                    } else {
                        j7 = this.zzH.zzd;
                    }
                    if (zzbfVar.zze(obj2) == -1) {
                        i4 = i3;
                    } else {
                        i4 = 3;
                    }
                    this.zzH = zzap(zzwtVar, jZzS, j3, j7, z13, i4);
                } else {
                    zzml zzmlVar10 = this.zzH;
                    obj2 = zzmlVar10.zzb.zza;
                    zzbf zzbfVar12 = zzmlVar10.zza;
                    if (z18) {
                    }
                    if (z13) {
                        j7 = jZzS;
                    } else {
                        j7 = this.zzH.zzd;
                    }
                    if (zzbfVar.zze(obj2) == -1) {
                        i4 = i3;
                    } else {
                        i4 = 3;
                    }
                    this.zzH = zzap(zzwtVar, jZzS, j3, j7, z13, i4);
                }
                zzak();
                zzZ(zzbfVar, this.zzH.zza);
                this.zzH = this.zzH.zzd(zzbfVar);
                if (!zzbfVar.zzg()) {
                    this.zzT = null;
                }
                zzat(zZzaC);
                this.zzi.zzh(2);
                throw th;
            }
        } else {
            i3 = 4;
            z12 = false;
        }
        zzmx[] zzmxVarArr = this.zzb;
        for (?? r6 = z12; r6 < 2; r6++) {
            zzmxVarArr[r6].zzn(zzbfVar2);
        }
        try {
            if (z18) {
                i3 = i3;
                zZzaC = z12;
                if (!zzbfVar2.zzg()) {
                    zzly zzlyVar = this.zzs;
                    for (zzlv zzlvVarZzm = zzlyVar.zzm(); zzlvVarZzm != null; zzlvVarZzm = zzlvVarZzm.zzp()) {
                        if (zzlvVarZzm.zzg.zza.equals(zzwtVarZzb)) {
                            zzlvVarZzm.zzg = zzlyVar.zzx(zzbfVar2, zzlvVarZzm.zzg);
                            zzlvVarZzm.zzs();
                        }
                    }
                    jZzS = zzS(zzwtVarZzb, jZzS, z8);
                }
            } else {
                try {
                    zzly zzlyVar2 = this.zzs;
                    try {
                        zZzaC = z12;
                        try {
                            int iZzw = zzlyVar2.zzw(zzbfVar, this.zzU, zzlyVar2.zzn() == null ? j4 : zzah(zzlyVar2.zzn()), (!zzaA() || zzlyVar2.zzo() == null) ? j4 : zzah(zzlyVar2.zzo()));
                            zzbfVar2 = zzbfVar;
                            if ((iZzw & 1) != 0) {
                                zzI(zZzaC);
                            } else if ((iZzw & 2) != 0) {
                                zzab();
                            }
                        } catch (Throwable th4) {
                            th = th4;
                            zzml zzmlVar11 = this.zzH;
                            zzbf zzbfVar13 = zzmlVar11.zza;
                            zzwt zzwtVar6 = zzmlVar11.zzb;
                            if (true != z7) {
                                j6 = j;
                            } else {
                                j6 = jZzS;
                            }
                            zzwtVar = zzwtVarZzb;
                            zzag(zzbfVar, zzwtVar, zzbfVar13, zzwtVar6, j6, false);
                            if (z18 || j3 != this.zzH.zzc) {
                                zzml zzmlVar12 = this.zzH;
                                obj2 = zzmlVar12.zzb.zza;
                                zzbf zzbfVar14 = zzmlVar12.zza;
                                z13 = (z18 || !z || zzbfVar14.zzg() || zzbfVar14.zzo(obj2, this.zzm).zzf) ? zZzaC : true;
                                if (z13) {
                                    j7 = jZzS;
                                } else {
                                    j7 = this.zzH.zzd;
                                }
                                if (zzbfVar.zze(obj2) == -1) {
                                    i4 = i3;
                                } else {
                                    i4 = 3;
                                }
                                this.zzH = zzap(zzwtVar, jZzS, j3, j7, z13, i4);
                            }
                            zzak();
                            zzZ(zzbfVar, this.zzH.zza);
                            this.zzH = this.zzH.zzd(zzbfVar);
                            if (!zzbfVar.zzg()) {
                                this.zzT = null;
                            }
                            zzat(zZzaC);
                            this.zzi.zzh(2);
                            throw th;
                        }
                    } catch (Throwable th5) {
                        th = th5;
                        zZzaC = z12;
                    }
                } catch (Throwable th6) {
                    th = th6;
                    i3 = i3;
                    zZzaC = z12;
                    zzml zzmlVar13 = this.zzH;
                    zzbf zzbfVar15 = zzmlVar13.zza;
                    zzwt zzwtVar7 = zzmlVar13.zzb;
                    if (true != z7) {
                        j6 = j;
                    } else {
                        j6 = jZzS;
                    }
                    zzwtVar = zzwtVarZzb;
                    zzag(zzbfVar, zzwtVar, zzbfVar15, zzwtVar7, j6, false);
                    if (z18) {
                        zzml zzmlVar14 = this.zzH;
                        obj2 = zzmlVar14.zzb.zza;
                        zzbf zzbfVar16 = zzmlVar14.zza;
                        if (z18) {
                        }
                        if (z13) {
                            j7 = jZzS;
                        } else {
                            j7 = this.zzH.zzd;
                        }
                        if (zzbfVar.zze(obj2) == -1) {
                            i4 = i3;
                        } else {
                            i4 = 3;
                        }
                        this.zzH = zzap(zzwtVar, jZzS, j3, j7, z13, i4);
                    } else {
                        zzml zzmlVar15 = this.zzH;
                        obj2 = zzmlVar15.zzb.zza;
                        zzbf zzbfVar17 = zzmlVar15.zza;
                        if (z18) {
                        }
                        if (z13) {
                            j7 = jZzS;
                        } else {
                            j7 = this.zzH.zzd;
                        }
                        if (zzbfVar.zze(obj2) == -1) {
                            i4 = i3;
                        } else {
                            i4 = 3;
                        }
                        this.zzH = zzap(zzwtVar, jZzS, j3, j7, z13, i4);
                    }
                    zzak();
                    zzZ(zzbfVar, this.zzH.zza);
                    this.zzH = this.zzH.zzd(zzbfVar);
                    if (!zzbfVar.zzg()) {
                        this.zzT = null;
                    }
                    zzat(zZzaC);
                    this.zzi.zzh(2);
                    throw th;
                }
            }
            zzml zzmlVar16 = this.zzH;
            zzwt zzwtVar8 = zzwtVarZzb;
            zzag(zzbfVar2, zzwtVar8, zzmlVar16.zza, zzmlVar16.zzb, true != z7 ? j : jZzS, false);
            zzbf zzbfVar18 = zzbfVar2;
            if (z18 || j3 != this.zzH.zzc) {
                zzml zzmlVar17 = this.zzH;
                Object obj4 = zzmlVar17.zzb.zza;
                zzbf zzbfVar19 = zzmlVar17.zza;
                boolean z19 = (!z18 || !z || zzbfVar19.zzg() || zzbfVar19.zzo(obj4, this.zzm).zzf) ? zZzaC : true;
                this.zzH = zzap(zzwtVar8, jZzS, j3, z19 ? jZzS : this.zzH.zzd, z19, zzbfVar18.zze(obj4) == -1 ? i3 : 3);
            }
            zzak();
            zzZ(zzbfVar18, this.zzH.zza);
            this.zzH = this.zzH.zzd(zzbfVar18);
            if (!zzbfVar18.zzg()) {
                this.zzT = null;
            }
            zzat(zZzaC);
            this.zzi.zzh(2);
        } catch (Throwable th7) {
            th = th7;
        }
    }

    private final void zzag(zzbf zzbfVar, zzwt zzwtVar, zzbf zzbfVar2, zzwt zzwtVar2, long j, boolean z) throws zzjd {
        if (!zzP(zzbfVar, zzwtVar)) {
            zzav zzavVar = zzwtVar.zzb() ? zzav.zza : this.zzH.zzo;
            if (this.zzo.zzj().equals(zzavVar)) {
                return;
            }
            zzM(zzavVar);
            zzam(this.zzH.zzo, zzavVar.zzb, false, false);
            return;
        }
        Object obj = zzwtVar.zza;
        zzbd zzbdVar = this.zzm;
        int i = zzbfVar.zzo(obj, zzbdVar).zzc;
        zzbe zzbeVar = this.zzl;
        zzbfVar.zzb(i, zzbeVar, 0L);
        zziw zziwVar = this.zzae;
        zzaf zzafVar = zzbeVar.zzj;
        String str = zzfk.zza;
        zziwVar.zza(zzafVar);
        if (j != -9223372036854775807L) {
            zziwVar.zzb(zzO(zzbfVar, obj, j));
            return;
        }
        if (!Objects.equals(!zzbfVar2.zzg() ? zzbfVar2.zzb(zzbfVar2.zzo(zzwtVar2.zza, zzbdVar).zzc, zzbeVar, 0L).zzb : null, zzbeVar.zzb) || z) {
            zziwVar.zzb(-9223372036854775807L);
        }
    }

    private final long zzah(zzlv zzlvVar) {
        if (zzlvVar == null) {
            return 0L;
        }
        long jZza = zzlvVar.zza();
        if (zzlvVar.zze) {
            int i = 0;
            while (true) {
                zzmx[] zzmxVarArr = this.zzb;
                if (i >= 2) {
                    break;
                }
                if (zzmxVarArr[i].zzp(zzlvVar)) {
                    long jZzf = zzmxVarArr[i].zzf(zzlvVar);
                    if (jZzf == Long.MIN_VALUE) {
                        return Long.MIN_VALUE;
                    }
                    jZza = Math.max(jZzf, jZza);
                }
                i++;
            }
        }
        return jZza;
    }

    /* JADX WARN: Code duplicated, block: B:119:0x0215 A[LOOP:9: B:118:0x0213->B:119:0x0215, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:185:0x0326  */
    /* JADX WARN: Code duplicated, block: B:63:0x0108 A[EDGE_INSN: B:63:0x0108->B:139:0x025c BREAK  A[LOOP:6: B:72:0x0126->B:76:0x0132]] */
    /* JADX WARN: Multi-variable type inference failed */
    private final void zzai() throws zzjd {
        int i;
        int i2;
        boolean z;
        zzlv zzlvVarZzm;
        zzlv zzlvVarZzp;
        boolean z2;
        zzmx[] zzmxVarArr;
        zzlv zzlvVarZzo;
        zzlw zzlwVarZzh;
        if (this.zzH.zza.zzg() || !this.zzt.zzb()) {
            return;
        }
        zzly zzlyVar = this.zzs;
        zzlyVar.zzf(this.zzU);
        if (zzlyVar.zzg() && (zzlwVarZzh = zzlyVar.zzh(this.zzU, this.zzH)) != null) {
            zzlv zzlvVarZzi = zzlyVar.zzi(zzlwVarZzh);
            if (!zzlvVarZzi.zzd) {
                zzlvVarZzi.zzt(this, zzlwVarZzh.zzb);
            } else if (zzlvVarZzi.zze) {
                this.zzi.zzd(8, zzlvVarZzi.zza).zza();
            }
            if (zzlyVar.zzm() == zzlvVarZzi) {
                zzU(zzlwVarZzh.zzb, true);
            }
            zzat(false);
        }
        if (this.zzO) {
            this.zzO = zzaG(zzlyVar.zzk());
            zzao();
        } else {
            zzan();
        }
        if (!this.zzL && this.zzy && !this.zzac && !zzaA() && (zzlvVarZzo = zzlyVar.zzo()) != null && zzlvVarZzo == zzlyVar.zzn() && zzlvVarZzo.zzp() != null && zzlvVarZzo.zzp().zze && zzaw(zzlvVarZzo.zzp()) <= 10000000) {
            zzlyVar.zzq();
            zzlv zzlvVarZzo2 = zzlyVar.zzo();
            if (zzlvVarZzo2 != null) {
                zzaat zzaatVarZzr = zzlvVarZzo2.zzr();
                int i3 = 0;
                while (true) {
                    zzmx[] zzmxVarArr2 = this.zzb;
                    if (i3 >= 2) {
                        break;
                    }
                    if (zzaatVarZzr.zza(i3) && zzmxVarArr2[i3].zza() && !zzmxVarArr2[i3].zzc()) {
                        zzmxVarArr2[i3].zzb();
                        zzas(zzlvVarZzo2, i3, false, zzlvVarZzo2.zzc());
                    }
                    i3++;
                }
                if (zzaA()) {
                    this.zzab = zzlvVarZzo2.zza.zzh();
                    if (!zzlvVarZzo2.zzd()) {
                        zzlyVar.zzs(zzlvVarZzo2);
                        zzat(false);
                        zzan();
                    }
                }
            }
        }
        zzlv zzlvVarZzn = zzlyVar.zzn();
        if (zzlvVarZzn == null) {
            i = 1;
            break;
        }
        if (zzlvVarZzn.zzp() != null && !this.zzL) {
            zzlv zzlvVarZzn2 = zzlyVar.zzn();
            if (!zzlvVarZzn2.zze) {
                i = 1;
                break;
            }
            int i4 = 0;
            while (true) {
                zzmx[] zzmxVarArr3 = this.zzb;
                if (i4 >= 2) {
                    if ((!zzaA() || zzlyVar.zzo() != zzlyVar.zzn()) && ((zzlvVarZzn.zzp().zze || this.zzU >= zzlvVarZzn.zzp().zzc()) && (!zzlvVarZzn.zzp().zze || zzaw(zzlvVarZzn.zzp()) <= 10000000))) {
                        zzaat zzaatVarZzr2 = zzlvVarZzn.zzr();
                        zzlv zzlvVarZzp2 = zzlyVar.zzp();
                        zzaat zzaatVarZzr3 = zzlvVarZzp2.zzr();
                        zzbf zzbfVar = this.zzH.zza;
                        i = 1;
                        zzag(zzbfVar, zzlvVarZzp2.zzg.zza, zzbfVar, zzlvVarZzn.zzg.zza, -9223372036854775807L, false);
                        if (zzlvVarZzp2.zze && (((z = this.zzy) && this.zzab != -9223372036854775807L) || zzlvVarZzp2.zza.zzh() != -9223372036854775807L)) {
                            this.zzab = -9223372036854775807L;
                            if (z && !this.zzac) {
                                int i5 = 0;
                                while (true) {
                                    if (i5 >= 2) {
                                        for (i2 = 0; i2 < 2; i2++) {
                                            zzmxVarArr3[i2].zzi(zzaatVarZzr2, zzaatVarZzr3, zzlvVarZzp2.zzc());
                                        }
                                        break;
                                        break;
                                    }
                                    if (zzaatVarZzr3.zza(i5)) {
                                        zzmxVarArr3[i5].zze();
                                        zzaal[] zzaalVarArr = zzaatVarZzr3.zzc;
                                        if (zzas.zzd(zzaalVarArr[i5].zzc().zzo, zzaalVarArr[i5].zzc().zzk) || zzmxVarArr3[i5].zzc()) {
                                        }
                                    }
                                    i5++;
                                }
                            }
                            long jZzc = zzlvVarZzp2.zzc();
                            for (int i6 = 0; i6 < 2; i6++) {
                                zzmxVarArr3[i6].zzj(jZzc);
                            }
                            if (!zzlvVarZzp2.zzd()) {
                                zzlyVar.zzs(zzlvVarZzp2);
                                zzat(false);
                                zzan();
                                break;
                            }
                            break;
                        }
                        while (i2 < 2) {
                            zzmxVarArr3[i2].zzi(zzaatVarZzr2, zzaatVarZzr3, zzlvVarZzp2.zzc());
                        }
                        break;
                    }
                } else if (zzmxVarArr3[i4].zzr(zzlvVarZzn2)) {
                    i4++;
                }
                i = 1;
                break;
            }
        } else {
            i = 1;
            if (zzlvVarZzn.zzg.zzj || this.zzL) {
                zzmx[] zzmxVarArr4 = this.zzb;
                for (int i7 = 0; i7 < 2; i7++) {
                    zzmx zzmxVar = zzmxVarArr4[i7];
                    if (zzmxVar.zzp(zzlvVarZzn) && zzmxVar.zzg(zzlvVarZzn)) {
                        long j = zzlvVarZzn.zzg.zze;
                        zzmxVar.zzh(zzlvVarZzn, (j == -9223372036854775807L || j == Long.MIN_VALUE) ? -9223372036854775807L : zzlvVarZzn.zza() + j);
                    }
                }
            }
        }
        zzlv zzlvVarZzn3 = zzlyVar.zzn();
        if (zzlvVarZzn3 != null && zzlyVar.zzm() != zzlvVarZzn3 && !zzlvVarZzn3.zzh) {
            zzlv zzlvVarZzn4 = zzlyVar.zzn();
            zzaat zzaatVarZzr4 = zzlvVarZzn4.zzr();
            int i8 = i;
            int i9 = 0;
            while (true) {
                zzmxVarArr = this.zzb;
                if (i9 >= 2) {
                    break;
                }
                int iZzd = zzmxVarArr[i9].zzd();
                int iZzH = zzmxVarArr[i9].zzH(zzlvVarZzn4, zzaatVarZzr4, this.zzo);
                this.zzS -= iZzd - zzmxVarArr[i9].zzd();
                i8 &= iZzH & 1;
                i9++;
            }
            if (i8 != 0) {
                for (int i10 = 0; i10 < 2; i10++) {
                    if (zzaatVarZzr4.zza(i10) && !zzmxVarArr[i10].zzp(zzlvVarZzn4)) {
                        zzas(zzlvVarZzn4, i10, false, zzlvVarZzn4.zzc());
                    }
                }
                zzlyVar.zzn().zzh = i;
            }
        }
        boolean z3 = false;
        while (zzay() && !this.zzL && (zzlvVarZzm = zzlyVar.zzm()) != null && (zzlvVarZzp = zzlvVarZzm.zzp()) != null && this.zzU >= zzlvVarZzp.zzc() && zzlvVarZzp.zzh) {
            if (z3) {
                zzC();
            }
            this.zzac = false;
            zzlv zzlvVarZzr = zzlyVar.zzr();
            zzlvVarZzr.getClass();
            if (this.zzH.zzb.zza.equals(zzlvVarZzr.zzg.zza.zza)) {
                zzwt zzwtVar = this.zzH.zzb;
                if (zzwtVar.zzb == -1) {
                    zzwt zzwtVar2 = zzlvVarZzr.zzg.zza;
                    if (zzwtVar2.zzb != -1 || zzwtVar.zze == zzwtVar2.zze) {
                        z2 = false;
                    } else {
                        z2 = true;
                    }
                } else {
                    z2 = false;
                }
            } else {
                z2 = false;
            }
            zzlw zzlwVar = zzlvVarZzr.zzg;
            boolean z4 = z2;
            zzwt zzwtVar3 = zzlwVar.zza;
            long j2 = zzlwVar.zzb;
            this.zzH = zzap(zzwtVar3, j2, zzlwVar.zzc, j2, !z4, 0);
            zzak();
            zzL();
            if (zzaA() && zzlvVarZzr == zzlyVar.zzo()) {
                zzmx[] zzmxVarArr5 = this.zzb;
                for (int i11 = 0; i11 < 2; i11++) {
                    zzmxVarArr5[i11].zzB();
                }
            }
            if (this.zzH.zze == 3) {
                zzJ();
            }
            zzaat zzaatVarZzr5 = zzlyVar.zzm().zzr();
            int i12 = 0;
            while (true) {
                zzmx[] zzmxVarArr6 = this.zzb;
                if (i12 < 2) {
                    if (zzaatVarZzr5.zza(i12)) {
                        zzmxVarArr6[i12].zzl();
                    }
                    i12++;
                }
            }
            z3 = true;
        }
        long j3 = this.zzaa.zzb;
    }

    private final void zzaj() {
        zzly zzlyVar = this.zzs;
        zzlyVar.zzt();
        zzlv zzlvVarZzl = zzlyVar.zzl();
        if (zzlvVarZzl != null) {
            if (!zzlvVarZzl.zzd || zzlvVarZzl.zze) {
                zzwr zzwrVar = zzlvVarZzl.zza;
                if (zzwrVar.zzn()) {
                    return;
                }
                if (this.zzg.zzj(this.zzv, this.zzH.zza, zzlvVarZzl.zzg.zza, zzlvVarZzl.zze ? zzwrVar.zzi() : 0L)) {
                    if (!zzlvVarZzl.zzd) {
                        zzlvVarZzl.zzt(this, zzlvVarZzl.zzg.zzb);
                        return;
                    }
                    zzls zzlsVar = new zzls();
                    zzlsVar.zza(this.zzU - zzlvVarZzl.zza());
                    zzlsVar.zzb(this.zzo.zzj().zzb);
                    zzlsVar.zzc(this.zzN);
                    zzlvVarZzl.zzj(new zzlt(zzlsVar, null));
                }
            }
        }
    }

    private final void zzak() {
        zzlv zzlvVarZzm = this.zzs.zzm();
        boolean z = false;
        if (zzlvVarZzm != null && zzlvVarZzm.zzg.zzi && this.zzK) {
            z = true;
        }
        this.zzL = z;
    }

    private final void zzal(zzav zzavVar, boolean z) throws zzjd {
        zzam(zzavVar, zzavVar.zzb, true, z);
    }

    private final void zzam(zzav zzavVar, float f, boolean z, boolean z2) throws zzjd {
        int i;
        if (z) {
            if (z2) {
                this.zzI.zza(1);
            }
            zzml zzmlVar = this.zzH;
            zzbf zzbfVar = zzmlVar.zza;
            zzwt zzwtVar = zzmlVar.zzb;
            long j = zzmlVar.zzc;
            long j2 = zzmlVar.zzd;
            int i2 = zzmlVar.zze;
            zzjd zzjdVar = zzmlVar.zzf;
            boolean z3 = zzmlVar.zzg;
            zzyw zzywVar = zzmlVar.zzh;
            zzaat zzaatVar = zzmlVar.zzi;
            List list = zzmlVar.zzj;
            zzwt zzwtVar2 = zzmlVar.zzk;
            boolean z4 = zzmlVar.zzl;
            int i3 = zzmlVar.zzm;
            int i4 = zzmlVar.zzn;
            long j3 = zzmlVar.zzq;
            long j4 = zzmlVar.zzr;
            long j5 = zzmlVar.zzs;
            long j6 = zzmlVar.zzt;
            boolean z5 = zzmlVar.zzp;
            this.zzH = new zzml(zzbfVar, zzwtVar, j, j2, i2, zzjdVar, z3, zzywVar, zzaatVar, list, zzwtVar2, z4, i3, i4, zzavVar, j3, j4, j5, j6, false);
        }
        float f2 = zzavVar.zzb;
        zzlv zzlvVarZzm = this.zzs.zzm();
        while (true) {
            i = 0;
            if (zzlvVarZzm == null) {
                break;
            }
            zzaal[] zzaalVarArr = zzlvVarZzm.zzr().zzc;
            int length = zzaalVarArr.length;
            while (i < length) {
                zzaal zzaalVar = zzaalVarArr[i];
                i++;
            }
            zzlvVarZzm = zzlvVarZzm.zzp();
        }
        zzmx[] zzmxVarArr = this.zzb;
        while (i < 2) {
            zzmxVarArr[i].zzm(f, f2);
            i++;
        }
    }

    private final void zzan() {
        long jZza;
        long jZza2;
        zzly zzlyVar = this.zzs;
        boolean zZzh = false;
        if (zzaG(zzlyVar.zzk())) {
            zzlv zzlvVarZzk = zzlyVar.zzk();
            long jZzav = zzav(zzlvVarZzk.zzg());
            if (zzlvVarZzk == zzlyVar.zzm()) {
                jZza = this.zzU;
                jZza2 = zzlvVarZzk.zza();
            } else {
                jZza = this.zzU - zzlvVarZzk.zza();
                jZza2 = zzlvVarZzk.zzg.zzb;
            }
            zzlq zzlqVar = new zzlq(this.zzv, this.zzH.zza, zzlvVarZzk.zzg.zza, jZza - jZza2, jZzav, this.zzo.zzj().zzb, this.zzH.zzl, this.zzM, zzP(this.zzH.zza, zzlvVarZzk.zzg.zza) ? this.zzae.zze() : -9223372036854775807L, this.zzN);
            zzlr zzlrVar = this.zzg;
            boolean zZzh2 = zzlrVar.zzh(zzlqVar);
            zzlv zzlvVarZzm = zzlyVar.zzm();
            if (zZzh2 || !zzlvVarZzm.zze || jZzav >= 500000 || this.zzn <= 0) {
                zZzh = zZzh2;
            } else {
                zzlvVarZzm.zza.zzf(this.zzH.zzs, false);
                zZzh = zzlrVar.zzh(zzlqVar);
            }
        }
        this.zzO = zZzh;
        if (zZzh) {
            zzlv zzlvVarZzk2 = zzlyVar.zzk();
            zzlvVarZzk2.getClass();
            zzls zzlsVar = new zzls();
            zzlsVar.zza(this.zzU - zzlvVarZzk2.zza());
            zzlsVar.zzb(this.zzo.zzj().zzb);
            zzlsVar.zzc(this.zzN);
            zzlvVarZzk2.zzj(new zzlt(zzlsVar, null));
        }
        zzao();
    }

    private final void zzao() {
        zzlv zzlvVarZzk = this.zzs.zzk();
        boolean z = true;
        if (!this.zzO && (zzlvVarZzk == null || !zzlvVarZzk.zza.zzn())) {
            z = false;
        }
        zzml zzmlVar = this.zzH;
        if (z != zzmlVar.zzg) {
            this.zzH = zzmlVar.zzg(z);
        }
    }

    /* JADX WARN: Code duplicated, block: B:36:0x0099  */
    private final zzml zzap(zzwt zzwtVar, long j, long j2, long j3, boolean z, int i) {
        List list;
        zzaat zzaatVar;
        zzlv zzlvVarZzm;
        int i2 = 0;
        this.zzX = (!this.zzX && j == this.zzH.zzs && zzwtVar.equals(this.zzH.zzb)) ? false : true;
        zzak();
        zzml zzmlVar = this.zzH;
        zzyw zzywVar = zzmlVar.zzh;
        zzaat zzaatVar2 = zzmlVar.zzi;
        List listZzi = zzmlVar.zzj;
        if (this.zzt.zzb()) {
            zzly zzlyVar = this.zzs;
            zzlv zzlvVarZzm2 = zzlyVar.zzm();
            zzyw zzywVarZzq = zzlvVarZzm2 == null ? zzyw.zza : zzlvVarZzm2.zzq();
            zzaat zzaatVarZzr = zzlvVarZzm2 == null ? this.zzf : zzlvVarZzm2.zzr();
            zzaal[] zzaalVarArr = zzaatVarZzr.zzc;
            zzgvj zzgvjVar = new zzgvj();
            boolean z2 = false;
            for (zzaal zzaalVar : zzaalVarArr) {
                if (zzaalVar != null) {
                    zzap zzapVar = zzaalVar.zzb(0).zzl;
                    if (zzapVar == null) {
                        zzgvjVar.zzf(new zzap(-9223372036854775807L, new zzao[0]));
                    } else {
                        zzgvjVar.zzf(zzapVar);
                        z2 = true;
                    }
                }
            }
            zzgvm zzgvmVarZzi = z2 ? zzgvjVar.zzi() : zzgvm.zzi();
            if (zzlvVarZzm2 != null) {
                zzlw zzlwVar = zzlvVarZzm2.zzg;
                if (zzlwVar.zzc != j2) {
                    zzlvVarZzm2.zzg = zzlwVar.zzb(j2);
                }
            }
            if (zzlyVar.zzm() == zzlyVar.zzn() && (zzlvVarZzm = zzlyVar.zzm()) != null) {
                zzaat zzaatVarZzr2 = zzlvVarZzm.zzr();
                while (true) {
                    zzmx[] zzmxVarArr = this.zzb;
                    if (i2 >= 2) {
                        break;
                    }
                    if (zzaatVarZzr2.zza(i2)) {
                        if (zzmxVarArr[i2].zze() != 1) {
                            break;
                        }
                        int i3 = zzaatVarZzr2.zzb[i2].zzb;
                    }
                    i2++;
                }
            }
            list = zzgvmVarZzi;
            zzywVar = zzywVarZzq;
            zzaatVar = zzaatVarZzr;
        } else {
            if (!zzwtVar.equals(this.zzH.zzb)) {
                zzaatVar2 = this.zzf;
                zzywVar = zzyw.zza;
                listZzi = zzgvm.zzi();
            }
            list = listZzi;
            zzaatVar = zzaatVar2;
        }
        if (z) {
            this.zzI.zzc(i);
        }
        return this.zzH.zzc(zzwtVar, j, j2, j3, zzau(), zzywVar, zzaatVar, list);
    }

    private final void zzaq() throws zzjd {
        zzar(new boolean[2], this.zzs.zzn().zzc());
    }

    private final void zzar(boolean[] zArr, long j) throws zzjd {
        zzmx[] zzmxVarArr;
        long j2;
        zzlv zzlvVarZzn = this.zzs.zzn();
        zzaat zzaatVarZzr = zzlvVarZzn.zzr();
        int i = 0;
        while (true) {
            zzmxVarArr = this.zzb;
            if (i >= 2) {
                break;
            }
            if (!zzaatVarZzr.zza(i)) {
                zzmxVarArr[i].zzG();
            }
            i++;
        }
        int i2 = 0;
        while (i2 < 2) {
            if (!zzaatVarZzr.zza(i2) || zzmxVarArr[i2].zzp(zzlvVarZzn)) {
                j2 = j;
            } else {
                j2 = j;
                zzas(zzlvVarZzn, i2, zArr[i2], j2);
            }
            i2++;
            j = j2;
        }
    }

    private final void zzas(zzlv zzlvVar, int i, boolean z, long j) throws zzjd {
        zzmx zzmxVar = this.zzb[i];
        if (zzmxVar.zzM()) {
            return;
        }
        boolean z2 = zzlvVar == this.zzs.zzm();
        zzaat zzaatVarZzr = zzlvVar.zzr();
        zzmw zzmwVar = zzaatVarZzr.zzb[i];
        zzaal zzaalVar = zzaatVarZzr.zzc[i];
        boolean z3 = zzay() && this.zzH.zze == 3;
        boolean z4 = !z && z3;
        this.zzS++;
        zzmxVar.zzx(zzmwVar, zzaalVar, zzlvVar.zzc[i], this.zzU, z4, z2, j, zzlvVar.zza(), zzlvVar.zzg.zza, this.zzo);
        zzmxVar.zzy(11, new zzlb(this), zzlvVar);
        if (z3 && z2) {
            zzmxVar.zzv();
        }
    }

    private final void zzat(boolean z) {
        zzlv zzlvVarZzk = this.zzs.zzk();
        zzwt zzwtVar = zzlvVarZzk == null ? this.zzH.zzb : zzlvVarZzk.zzg.zza;
        boolean zEquals = this.zzH.zzk.equals(zzwtVar);
        if (!zEquals) {
            this.zzH = this.zzH.zzh(zzwtVar);
        }
        zzml zzmlVar = this.zzH;
        zzmlVar.zzq = zzlvVarZzk == null ? zzmlVar.zzs : zzlvVarZzk.zzf();
        this.zzH.zzr = zzau();
        if ((!zEquals || z) && zzlvVarZzk != null && zzlvVarZzk.zze) {
            zzax(zzlvVarZzk.zzg.zza, zzlvVarZzk.zzq(), zzlvVarZzk.zzr());
        }
    }

    private final long zzau() {
        return zzav(this.zzH.zzq);
    }

    private final long zzav(long j) {
        zzlv zzlvVarZzk = this.zzs.zzk();
        if (zzlvVarZzk == null) {
            return 0L;
        }
        return Math.max(0L, j - (this.zzU - zzlvVarZzk.zza()));
    }

    private final long zzaw(zzlv zzlvVar) {
        zzgsj.zzi(zzlvVar.zze);
        return (long) ((zzlvVar.zzc() - this.zzU) / this.zzo.zzj().zzb);
    }

    private final void zzax(zzwt zzwtVar, zzyw zzywVar, zzaat zzaatVar) {
        long jZza;
        long jZza2;
        zzly zzlyVar = this.zzs;
        zzlv zzlvVarZzk = zzlyVar.zzk();
        zzlvVarZzk.getClass();
        if (zzlvVarZzk == zzlyVar.zzm()) {
            jZza = this.zzU;
            jZza2 = zzlvVarZzk.zza();
        } else {
            jZza = this.zzU - zzlvVarZzk.zza();
            jZza2 = zzlvVarZzk.zzg.zzb;
        }
        this.zzg.zzb(new zzlq(this.zzv, this.zzH.zza, zzwtVar, jZza - jZza2, zzav(zzlvVarZzk.zzf()), this.zzo.zzj().zzb, this.zzH.zzl, this.zzM, zzP(this.zzH.zza, zzlvVarZzk.zzg.zza) ? this.zzae.zze() : -9223372036854775807L, this.zzN), zzywVar, zzaatVar.zzc);
    }

    private final boolean zzay() {
        zzml zzmlVar = this.zzH;
        return zzmlVar.zzl && zzmlVar.zzn == 0;
    }

    private final void zzaz(int i) throws zzjd, IOException {
        zzmx zzmxVar = this.zzb[i];
        try {
            zzlv zzlvVarZzm = this.zzs.zzm();
            if (zzlvVarZzm == null) {
                throw null;
            }
            zzlv zzlvVar = zzlvVarZzm;
            zzmxVar.zzu(zzlvVarZzm);
        } catch (IOException | RuntimeException e) {
            zzmxVar.zze();
            throw e;
        }
    }

    static int zzr(zzbe zzbeVar, zzbd zzbdVar, int i, boolean z, Object obj, zzbf zzbfVar, zzbf zzbfVar2) {
        zzbf zzbfVar3 = zzbfVar;
        Object obj2 = zzbfVar3.zzb(zzbfVar3.zzo(obj, zzbdVar).zzc, zzbeVar, 0L).zzb;
        for (int i2 = 0; i2 < zzbfVar2.zza(); i2++) {
            if (zzbfVar2.zzb(i2, zzbeVar, 0L).zzb.equals(obj2)) {
                return i2;
            }
        }
        int iZze = zzbfVar3.zze(obj);
        int iZzc = zzbfVar3.zzc();
        int iZze2 = -1;
        int i3 = 0;
        while (i3 < iZzc && iZze2 == -1) {
            zzbf zzbfVar4 = zzbfVar3;
            int iZzl = zzbfVar4.zzl(iZze, zzbdVar, zzbeVar, i, z);
            if (iZzl == -1) {
                iZze2 = -1;
                break;
            }
            iZze2 = zzbfVar2.zze(zzbfVar4.zzf(iZzl));
            i3++;
            zzbfVar3 = zzbfVar4;
            iZze = iZzl;
        }
        if (iZze2 == -1) {
            return -1;
        }
        return zzbfVar2.zzd(iZze2, zzbdVar, false).zzc;
    }

    static final /* synthetic */ void zzz(zzmp zzmpVar) {
        try {
            zzaF(zzmpVar);
        } catch (zzjd e) {
            zzef.zzf("ExoPlayerImplInternal", "Unexpected error delivering message on external thread.", e);
            throw new RuntimeException(e);
        }
    }

    /* JADX WARN: Code duplicated, block: B:287:0x0616 A[Catch: RuntimeException -> 0x0717, zzjd -> 0x0719, IOException -> 0x0746, zzvt -> 0x074d, zzhj -> 0x0754, zzat -> 0x075b, zzto -> 0x0771, TryCatch #25 {zzjd -> 0x0719, RuntimeException -> 0x0717, blocks: (B:243:0x0531, B:247:0x053a, B:249:0x053e, B:250:0x0549, B:252:0x054f, B:307:0x066b, B:310:0x0672, B:312:0x0676, B:314:0x067e, B:315:0x0681, B:316:0x0684, B:318:0x068a, B:320:0x0693, B:322:0x069d, B:324:0x06a3, B:326:0x06a9, B:333:0x06cb, B:335:0x06d1, B:339:0x06db, B:349:0x06f5, B:346:0x06ee, B:348:0x06f2, B:327:0x06b0, B:330:0x06be, B:331:0x06c6, B:332:0x06c7, B:254:0x055c, B:256:0x0562, B:258:0x0566, B:285:0x0609, B:287:0x0616, B:289:0x0626, B:291:0x062d, B:293:0x0631, B:297:0x063a, B:299:0x0649, B:301:0x064f, B:303:0x0659, B:304:0x065e, B:305:0x0663, B:306:0x0668, B:261:0x0573, B:263:0x0577, B:265:0x0589, B:267:0x0594, B:269:0x059e, B:273:0x05a7, B:275:0x05b1, B:281:0x05bc, B:352:0x06ff, B:356:0x0708), top: B:450:0x0012 }] */
    /* JADX WARN: Code duplicated, block: B:291:0x062d A[Catch: RuntimeException -> 0x0717, zzjd -> 0x0719, IOException -> 0x0746, zzvt -> 0x074d, zzhj -> 0x0754, zzat -> 0x075b, zzto -> 0x0771, TryCatch #25 {zzjd -> 0x0719, RuntimeException -> 0x0717, blocks: (B:243:0x0531, B:247:0x053a, B:249:0x053e, B:250:0x0549, B:252:0x054f, B:307:0x066b, B:310:0x0672, B:312:0x0676, B:314:0x067e, B:315:0x0681, B:316:0x0684, B:318:0x068a, B:320:0x0693, B:322:0x069d, B:324:0x06a3, B:326:0x06a9, B:333:0x06cb, B:335:0x06d1, B:339:0x06db, B:349:0x06f5, B:346:0x06ee, B:348:0x06f2, B:327:0x06b0, B:330:0x06be, B:331:0x06c6, B:332:0x06c7, B:254:0x055c, B:256:0x0562, B:258:0x0566, B:285:0x0609, B:287:0x0616, B:289:0x0626, B:291:0x062d, B:293:0x0631, B:297:0x063a, B:299:0x0649, B:301:0x064f, B:303:0x0659, B:304:0x065e, B:305:0x0663, B:306:0x0668, B:261:0x0573, B:263:0x0577, B:265:0x0589, B:267:0x0594, B:269:0x059e, B:273:0x05a7, B:275:0x05b1, B:281:0x05bc, B:352:0x06ff, B:356:0x0708), top: B:450:0x0012 }] */
    /* JADX WARN: Code duplicated, block: B:293:0x0631 A[Catch: RuntimeException -> 0x0717, zzjd -> 0x0719, IOException -> 0x0746, zzvt -> 0x074d, zzhj -> 0x0754, zzat -> 0x075b, zzto -> 0x0771, TryCatch #25 {zzjd -> 0x0719, RuntimeException -> 0x0717, blocks: (B:243:0x0531, B:247:0x053a, B:249:0x053e, B:250:0x0549, B:252:0x054f, B:307:0x066b, B:310:0x0672, B:312:0x0676, B:314:0x067e, B:315:0x0681, B:316:0x0684, B:318:0x068a, B:320:0x0693, B:322:0x069d, B:324:0x06a3, B:326:0x06a9, B:333:0x06cb, B:335:0x06d1, B:339:0x06db, B:349:0x06f5, B:346:0x06ee, B:348:0x06f2, B:327:0x06b0, B:330:0x06be, B:331:0x06c6, B:332:0x06c7, B:254:0x055c, B:256:0x0562, B:258:0x0566, B:285:0x0609, B:287:0x0616, B:289:0x0626, B:291:0x062d, B:293:0x0631, B:297:0x063a, B:299:0x0649, B:301:0x064f, B:303:0x0659, B:304:0x065e, B:305:0x0663, B:306:0x0668, B:261:0x0573, B:263:0x0577, B:265:0x0589, B:267:0x0594, B:269:0x059e, B:273:0x05a7, B:275:0x05b1, B:281:0x05bc, B:352:0x06ff, B:356:0x0708), top: B:450:0x0012 }] */
    /* JADX WARN: Code duplicated, block: B:295:0x0637  */
    /* JADX WARN: Code duplicated, block: B:296:0x0638 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:297:0x063a A[Catch: RuntimeException -> 0x0717, zzjd -> 0x0719, IOException -> 0x0746, zzvt -> 0x074d, zzhj -> 0x0754, zzat -> 0x075b, zzto -> 0x0771, TryCatch #25 {zzjd -> 0x0719, RuntimeException -> 0x0717, blocks: (B:243:0x0531, B:247:0x053a, B:249:0x053e, B:250:0x0549, B:252:0x054f, B:307:0x066b, B:310:0x0672, B:312:0x0676, B:314:0x067e, B:315:0x0681, B:316:0x0684, B:318:0x068a, B:320:0x0693, B:322:0x069d, B:324:0x06a3, B:326:0x06a9, B:333:0x06cb, B:335:0x06d1, B:339:0x06db, B:349:0x06f5, B:346:0x06ee, B:348:0x06f2, B:327:0x06b0, B:330:0x06be, B:331:0x06c6, B:332:0x06c7, B:254:0x055c, B:256:0x0562, B:258:0x0566, B:285:0x0609, B:287:0x0616, B:289:0x0626, B:291:0x062d, B:293:0x0631, B:297:0x063a, B:299:0x0649, B:301:0x064f, B:303:0x0659, B:304:0x065e, B:305:0x0663, B:306:0x0668, B:261:0x0573, B:263:0x0577, B:265:0x0589, B:267:0x0594, B:269:0x059e, B:273:0x05a7, B:275:0x05b1, B:281:0x05bc, B:352:0x06ff, B:356:0x0708), top: B:450:0x0012 }] */
    /* JADX WARN: Code duplicated, block: B:299:0x0649 A[Catch: RuntimeException -> 0x0717, zzjd -> 0x0719, IOException -> 0x0746, zzvt -> 0x074d, zzhj -> 0x0754, zzat -> 0x075b, zzto -> 0x0771, TryCatch #25 {zzjd -> 0x0719, RuntimeException -> 0x0717, blocks: (B:243:0x0531, B:247:0x053a, B:249:0x053e, B:250:0x0549, B:252:0x054f, B:307:0x066b, B:310:0x0672, B:312:0x0676, B:314:0x067e, B:315:0x0681, B:316:0x0684, B:318:0x068a, B:320:0x0693, B:322:0x069d, B:324:0x06a3, B:326:0x06a9, B:333:0x06cb, B:335:0x06d1, B:339:0x06db, B:349:0x06f5, B:346:0x06ee, B:348:0x06f2, B:327:0x06b0, B:330:0x06be, B:331:0x06c6, B:332:0x06c7, B:254:0x055c, B:256:0x0562, B:258:0x0566, B:285:0x0609, B:287:0x0616, B:289:0x0626, B:291:0x062d, B:293:0x0631, B:297:0x063a, B:299:0x0649, B:301:0x064f, B:303:0x0659, B:304:0x065e, B:305:0x0663, B:306:0x0668, B:261:0x0573, B:263:0x0577, B:265:0x0589, B:267:0x0594, B:269:0x059e, B:273:0x05a7, B:275:0x05b1, B:281:0x05bc, B:352:0x06ff, B:356:0x0708), top: B:450:0x0012 }] */
    /* JADX WARN: Code duplicated, block: B:301:0x064f A[Catch: RuntimeException -> 0x0717, zzjd -> 0x0719, IOException -> 0x0746, zzvt -> 0x074d, zzhj -> 0x0754, zzat -> 0x075b, zzto -> 0x0771, TryCatch #25 {zzjd -> 0x0719, RuntimeException -> 0x0717, blocks: (B:243:0x0531, B:247:0x053a, B:249:0x053e, B:250:0x0549, B:252:0x054f, B:307:0x066b, B:310:0x0672, B:312:0x0676, B:314:0x067e, B:315:0x0681, B:316:0x0684, B:318:0x068a, B:320:0x0693, B:322:0x069d, B:324:0x06a3, B:326:0x06a9, B:333:0x06cb, B:335:0x06d1, B:339:0x06db, B:349:0x06f5, B:346:0x06ee, B:348:0x06f2, B:327:0x06b0, B:330:0x06be, B:331:0x06c6, B:332:0x06c7, B:254:0x055c, B:256:0x0562, B:258:0x0566, B:285:0x0609, B:287:0x0616, B:289:0x0626, B:291:0x062d, B:293:0x0631, B:297:0x063a, B:299:0x0649, B:301:0x064f, B:303:0x0659, B:304:0x065e, B:305:0x0663, B:306:0x0668, B:261:0x0573, B:263:0x0577, B:265:0x0589, B:267:0x0594, B:269:0x059e, B:273:0x05a7, B:275:0x05b1, B:281:0x05bc, B:352:0x06ff, B:356:0x0708), top: B:450:0x0012 }] */
    /* JADX WARN: Code duplicated, block: B:303:0x0659 A[Catch: RuntimeException -> 0x0717, zzjd -> 0x0719, IOException -> 0x0746, zzvt -> 0x074d, zzhj -> 0x0754, zzat -> 0x075b, zzto -> 0x0771, LOOP:7: B:302:0x0657->B:303:0x0659, LOOP_END, TryCatch #25 {zzjd -> 0x0719, RuntimeException -> 0x0717, blocks: (B:243:0x0531, B:247:0x053a, B:249:0x053e, B:250:0x0549, B:252:0x054f, B:307:0x066b, B:310:0x0672, B:312:0x0676, B:314:0x067e, B:315:0x0681, B:316:0x0684, B:318:0x068a, B:320:0x0693, B:322:0x069d, B:324:0x06a3, B:326:0x06a9, B:333:0x06cb, B:335:0x06d1, B:339:0x06db, B:349:0x06f5, B:346:0x06ee, B:348:0x06f2, B:327:0x06b0, B:330:0x06be, B:331:0x06c6, B:332:0x06c7, B:254:0x055c, B:256:0x0562, B:258:0x0566, B:285:0x0609, B:287:0x0616, B:289:0x0626, B:291:0x062d, B:293:0x0631, B:297:0x063a, B:299:0x0649, B:301:0x064f, B:303:0x0659, B:304:0x065e, B:305:0x0663, B:306:0x0668, B:261:0x0573, B:263:0x0577, B:265:0x0589, B:267:0x0594, B:269:0x059e, B:273:0x05a7, B:275:0x05b1, B:281:0x05bc, B:352:0x06ff, B:356:0x0708), top: B:450:0x0012 }] */
    /* JADX WARN: Code duplicated, block: B:309:0x0671  */
    /* JADX WARN: Code duplicated, block: B:312:0x0676 A[Catch: RuntimeException -> 0x0717, zzjd -> 0x0719, IOException -> 0x0746, zzvt -> 0x074d, zzhj -> 0x0754, zzat -> 0x075b, zzto -> 0x0771, TryCatch #25 {zzjd -> 0x0719, RuntimeException -> 0x0717, blocks: (B:243:0x0531, B:247:0x053a, B:249:0x053e, B:250:0x0549, B:252:0x054f, B:307:0x066b, B:310:0x0672, B:312:0x0676, B:314:0x067e, B:315:0x0681, B:316:0x0684, B:318:0x068a, B:320:0x0693, B:322:0x069d, B:324:0x06a3, B:326:0x06a9, B:333:0x06cb, B:335:0x06d1, B:339:0x06db, B:349:0x06f5, B:346:0x06ee, B:348:0x06f2, B:327:0x06b0, B:330:0x06be, B:331:0x06c6, B:332:0x06c7, B:254:0x055c, B:256:0x0562, B:258:0x0566, B:285:0x0609, B:287:0x0616, B:289:0x0626, B:291:0x062d, B:293:0x0631, B:297:0x063a, B:299:0x0649, B:301:0x064f, B:303:0x0659, B:304:0x065e, B:305:0x0663, B:306:0x0668, B:261:0x0573, B:263:0x0577, B:265:0x0589, B:267:0x0594, B:269:0x059e, B:273:0x05a7, B:275:0x05b1, B:281:0x05bc, B:352:0x06ff, B:356:0x0708), top: B:450:0x0012 }] */
    /* JADX WARN: Code duplicated, block: B:314:0x067e A[Catch: RuntimeException -> 0x0717, zzjd -> 0x0719, IOException -> 0x0746, zzvt -> 0x074d, zzhj -> 0x0754, zzat -> 0x075b, zzto -> 0x0771, TryCatch #25 {zzjd -> 0x0719, RuntimeException -> 0x0717, blocks: (B:243:0x0531, B:247:0x053a, B:249:0x053e, B:250:0x0549, B:252:0x054f, B:307:0x066b, B:310:0x0672, B:312:0x0676, B:314:0x067e, B:315:0x0681, B:316:0x0684, B:318:0x068a, B:320:0x0693, B:322:0x069d, B:324:0x06a3, B:326:0x06a9, B:333:0x06cb, B:335:0x06d1, B:339:0x06db, B:349:0x06f5, B:346:0x06ee, B:348:0x06f2, B:327:0x06b0, B:330:0x06be, B:331:0x06c6, B:332:0x06c7, B:254:0x055c, B:256:0x0562, B:258:0x0566, B:285:0x0609, B:287:0x0616, B:289:0x0626, B:291:0x062d, B:293:0x0631, B:297:0x063a, B:299:0x0649, B:301:0x064f, B:303:0x0659, B:304:0x065e, B:305:0x0663, B:306:0x0668, B:261:0x0573, B:263:0x0577, B:265:0x0589, B:267:0x0594, B:269:0x059e, B:273:0x05a7, B:275:0x05b1, B:281:0x05bc, B:352:0x06ff, B:356:0x0708), top: B:450:0x0012 }] */
    /* JADX WARN: Code duplicated, block: B:332:0x06c7 A[Catch: RuntimeException -> 0x0717, zzjd -> 0x0719, IOException -> 0x0746, zzvt -> 0x074d, zzhj -> 0x0754, zzat -> 0x075b, zzto -> 0x0771, TryCatch #25 {zzjd -> 0x0719, RuntimeException -> 0x0717, blocks: (B:243:0x0531, B:247:0x053a, B:249:0x053e, B:250:0x0549, B:252:0x054f, B:307:0x066b, B:310:0x0672, B:312:0x0676, B:314:0x067e, B:315:0x0681, B:316:0x0684, B:318:0x068a, B:320:0x0693, B:322:0x069d, B:324:0x06a3, B:326:0x06a9, B:333:0x06cb, B:335:0x06d1, B:339:0x06db, B:349:0x06f5, B:346:0x06ee, B:348:0x06f2, B:327:0x06b0, B:330:0x06be, B:331:0x06c6, B:332:0x06c7, B:254:0x055c, B:256:0x0562, B:258:0x0566, B:285:0x0609, B:287:0x0616, B:289:0x0626, B:291:0x062d, B:293:0x0631, B:297:0x063a, B:299:0x0649, B:301:0x064f, B:303:0x0659, B:304:0x065e, B:305:0x0663, B:306:0x0668, B:261:0x0573, B:263:0x0577, B:265:0x0589, B:267:0x0594, B:269:0x059e, B:273:0x05a7, B:275:0x05b1, B:281:0x05bc, B:352:0x06ff, B:356:0x0708), top: B:450:0x0012 }] */
    /* JADX WARN: Code duplicated, block: B:338:0x06da  */
    /* JADX WARN: Code duplicated, block: B:370:0x072e  */
    /* JADX WARN: Code duplicated, block: B:381:0x0761  */
    /* JADX WARN: Code duplicated, block: B:383:0x0765  */
    /* JADX WARN: Code duplicated, block: B:384:0x0768  */
    /* JADX WARN: Code duplicated, block: B:385:0x076b  */
    /* JADX WARN: Code duplicated, block: B:419:0x07fa  */
    /* JADX WARN: Code duplicated, block: B:421:0x07fe  */
    /* JADX WARN: Code duplicated, block: B:424:0x0808  */
    /* JADX WARN: Code duplicated, block: B:426:0x0814 A[LOOP:9: B:426:0x0814->B:428:0x081e, LOOP_START] */
    /* JADX WARN: Code duplicated, block: B:428:0x081e A[LOOP:9: B:426:0x0814->B:428:0x081e, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:432:0x0847  */
    /* JADX WARN: Code duplicated, block: B:463:0x0684 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:465:0x0681 A[SYNTHETIC] */
    /* JADX WARN: Instruction removed from duplicated block: B:301:0x064f, please report this as an issue */
    /* JADX WARN: Not initialized variable reg: 20, insn: 0x071a: MOVE (r11 I:??[OBJECT, ARRAY]) = (r20 I:??[OBJECT, ARRAY]), block:B:361:0x071a */
    @Override // android.os.Handler.Callback
    public final boolean handleMessage(Message message) throws Throwable {
        int i;
        int i2;
        zzjd zzjdVar;
        boolean z;
        int i3;
        zzly zzlyVar;
        zzwt zzwtVar;
        zzlv zzlvVarZzn;
        String str;
        boolean z2;
        boolean z3;
        boolean z4;
        zzlv zzlvVarZzm;
        int i4;
        boolean zZzi;
        boolean z5;
        int i5;
        int i6;
        zzmx[] zzmxVarArr;
        zzml zzmlVar;
        int i7;
        String str2 = "Playback error";
        try {
            try {
                try {
                    zzd zzdVar = null;
                    try {
                        switch (message.what) {
                            case 1:
                                zzE(message.arg1 != 0, message.arg2 >> 4, true, message.arg2 & 15);
                                z = true;
                                zzC();
                                return z;
                            case 2:
                                z2 = true;
                                boolean z6 = false;
                                try {
                                    long jUptimeMillis = SystemClock.uptimeMillis();
                                    this.zzi.zzk(2);
                                    boolean z7 = this.zzA;
                                    if (!z7) {
                                        zzai();
                                    }
                                    int i8 = this.zzH.zze;
                                    if (i8 != 1 && i8 != 4) {
                                        if (z7) {
                                            zzai();
                                        }
                                        zzly zzlyVar2 = this.zzs;
                                        zzlv zzlvVarZzm2 = zzlyVar2.zzm();
                                        if (zzlvVarZzm2 != null) {
                                            Trace.beginSection("doSomeWork");
                                            zzL();
                                            if (zzlvVarZzm2.zze) {
                                                this.zzV = zzfk.zzq(SystemClock.elapsedRealtime());
                                                zzlvVarZzm2.zza.zzf(this.zzH.zzs - this.zzn, false);
                                                z3 = true;
                                                z4 = true;
                                                int i9 = 0;
                                                while (true) {
                                                    zzmx[] zzmxVarArr2 = this.zzb;
                                                    if (i9 < 2) {
                                                        zzmx zzmxVar = zzmxVarArr2[i9];
                                                        if (zzmxVar.zzd() == 0) {
                                                            zzN(i9, z6);
                                                            i7 = i9;
                                                        } else {
                                                            int i10 = i9;
                                                            zzmxVar.zzs(this.zzU, this.zzV);
                                                            z3 = z3 && zzmxVar.zzo();
                                                            boolean zZzt = zzmxVar.zzt(zzlvVarZzm2);
                                                            i7 = i10;
                                                            zzN(i7, zZzt);
                                                            z4 = z4 && zZzt;
                                                            if (!zZzt) {
                                                                zzaz(i7);
                                                            }
                                                        }
                                                        i9 = i7 + 1;
                                                        z6 = false;
                                                    }
                                                }
                                            } else {
                                                zzlvVarZzm2.zza.zzc();
                                                z3 = true;
                                                z4 = true;
                                            }
                                            long j = zzlvVarZzm2.zzg.zze;
                                            long j2 = -9223372036854775807L;
                                            if (z3 && zzlvVarZzm2.zze) {
                                                if (j == -9223372036854775807L || j <= this.zzH.zzs) {
                                                    if (this.zzL) {
                                                        this.zzL = false;
                                                        zzE(false, this.zzH.zzn, false, 5);
                                                    }
                                                    if (zzlvVarZzm2.zzg.zzj) {
                                                        zzB(4);
                                                        zzK();
                                                        j2 = -9223372036854775807L;
                                                    }
                                                }
                                                if (this.zzH.zze == 2) {
                                                    i6 = 0;
                                                    while (true) {
                                                        zzmxVarArr = this.zzb;
                                                        if (i6 < 2) {
                                                            if (zzmxVarArr[i6].zzp(zzlvVarZzm2)) {
                                                                zzaz(i6);
                                                            }
                                                            i6++;
                                                        } else {
                                                            zzmlVar = this.zzH;
                                                            if (!zzmlVar.zzg || zzmlVar.zzr >= 500000 || !zzaG(zzlyVar2.zzk()) || !zzay()) {
                                                                this.zzZ = j2;
                                                            } else if (this.zzZ == j2) {
                                                                this.zzZ = SystemClock.elapsedRealtime();
                                                            } else if (SystemClock.elapsedRealtime() - this.zzZ >= 4000) {
                                                                throw new zzfc(0, 4000);
                                                            }
                                                        }
                                                    }
                                                } else {
                                                    this.zzZ = j2;
                                                }
                                                if (zzay() || this.zzH.zze != 3) {
                                                    z5 = false;
                                                } else {
                                                    z5 = true;
                                                }
                                                boolean z8 = this.zzH.zzp;
                                                i5 = this.zzH.zze;
                                                if (i5 != 4 && (z5 || i5 == 2 || (i5 == 3 && this.zzS != 0))) {
                                                    zzQ(jUptimeMillis);
                                                }
                                                Trace.endSection();
                                                z = true;
                                                zzC();
                                                return z;
                                            }
                                            zzml zzmlVar2 = this.zzH;
                                            if (zzmlVar2.zze != 2) {
                                                j2 = -9223372036854775807L;
                                                z4 = z4;
                                                if (this.zzH.zze == 3) {
                                                    if (this.zzS == 0) {
                                                        if (!zzae()) {
                                                            zzaD(zzay(), false);
                                                            zzB(2);
                                                            if (this.zzM) {
                                                                for (zzlvVarZzm = zzlyVar2.zzm(); zzlvVarZzm != null; zzlvVarZzm = zzlvVarZzm.zzp()) {
                                                                    for (zzaal zzaalVar : zzlvVarZzm.zzr().zzc) {
                                                                    }
                                                                }
                                                                this.zzae.zzc();
                                                            }
                                                            zzK();
                                                        }
                                                    } else if (!z4) {
                                                        zzaD(zzay(), false);
                                                        zzB(2);
                                                        if (this.zzM) {
                                                            while (zzlvVarZzm != null) {
                                                                while (i4 < r7) {
                                                                }
                                                            }
                                                            this.zzae.zzc();
                                                        }
                                                        zzK();
                                                    }
                                                }
                                            } else {
                                                if (this.zzS == 0) {
                                                    zZzi = zzae();
                                                } else if (z4) {
                                                    if (zzmlVar2.zzg) {
                                                        zzlv zzlvVarZzm3 = zzlyVar2.zzm();
                                                        long jZze = zzP(this.zzH.zza, zzlvVarZzm3.zzg.zza) ? this.zzae.zze() : -9223372036854775807L;
                                                        zzlv zzlvVarZzk = zzlyVar2.zzk();
                                                        boolean z9 = zzlvVarZzk.zzd() && zzlvVarZzk.zzg.zzj;
                                                        boolean z10 = zzlvVarZzk.zzg.zza.zzb() && !zzlvVarZzk.zze;
                                                        if (!z9 && !z10) {
                                                            zZzi = this.zzg.zzi(new zzlq(this.zzv, this.zzH.zza, zzlvVarZzm3.zzg.zza, this.zzU - zzlvVarZzm3.zza(), zzav(zzlvVarZzk.zzf()), this.zzo.zzj().zzb, this.zzH.zzl, this.zzM, jZze, this.zzN));
                                                        }
                                                        zzB(3);
                                                        this.zzY = null;
                                                        if (zzay()) {
                                                            zzaD(false, false);
                                                            this.zzo.zza();
                                                            zzJ();
                                                        }
                                                    }
                                                    j2 = -9223372036854775807L;
                                                    zzB(3);
                                                    this.zzY = null;
                                                    if (zzay()) {
                                                        zzaD(false, false);
                                                        this.zzo.zza();
                                                        zzJ();
                                                    }
                                                } else {
                                                    j2 = -9223372036854775807L;
                                                    z4 = z4;
                                                    if (this.zzH.zze == 3) {
                                                        if (this.zzS == 0) {
                                                            if (!zzae()) {
                                                                zzaD(zzay(), false);
                                                                zzB(2);
                                                                if (this.zzM) {
                                                                    while (zzlvVarZzm != null) {
                                                                        while (i4 < r7) {
                                                                        }
                                                                    }
                                                                    this.zzae.zzc();
                                                                }
                                                                zzK();
                                                            }
                                                        } else if (!z4) {
                                                            zzaD(zzay(), false);
                                                            zzB(2);
                                                            if (this.zzM) {
                                                                while (zzlvVarZzm != null) {
                                                                    while (i4 < r7) {
                                                                    }
                                                                }
                                                                this.zzae.zzc();
                                                            }
                                                            zzK();
                                                        }
                                                    }
                                                }
                                                if (zZzi) {
                                                    zzB(3);
                                                    this.zzY = null;
                                                    if (zzay()) {
                                                        zzaD(false, false);
                                                        this.zzo.zza();
                                                        zzJ();
                                                    }
                                                } else if (this.zzH.zze == 3) {
                                                    if (this.zzS == 0) {
                                                        if (!zzae()) {
                                                            zzaD(zzay(), false);
                                                            zzB(2);
                                                            if (this.zzM) {
                                                                while (zzlvVarZzm != null) {
                                                                    while (i4 < r7) {
                                                                    }
                                                                }
                                                                this.zzae.zzc();
                                                            }
                                                            zzK();
                                                        }
                                                    } else if (!z4) {
                                                        zzaD(zzay(), false);
                                                        zzB(2);
                                                        if (this.zzM) {
                                                            while (zzlvVarZzm != null) {
                                                                while (i4 < r7) {
                                                                }
                                                            }
                                                            this.zzae.zzc();
                                                        }
                                                        zzK();
                                                    }
                                                }
                                            }
                                            if (this.zzH.zze == 2) {
                                                i6 = 0;
                                                while (true) {
                                                    zzmxVarArr = this.zzb;
                                                    if (i6 < 2) {
                                                        if (zzmxVarArr[i6].zzp(zzlvVarZzm2)) {
                                                            zzaz(i6);
                                                        }
                                                        i6++;
                                                    } else {
                                                        zzmlVar = this.zzH;
                                                        if (!zzmlVar.zzg) {
                                                            this.zzZ = j2;
                                                        } else {
                                                            this.zzZ = j2;
                                                        }
                                                    }
                                                }
                                            } else {
                                                this.zzZ = j2;
                                            }
                                            if (zzay()) {
                                                z5 = false;
                                            } else {
                                                z5 = false;
                                            }
                                            boolean z11 = this.zzH.zzp;
                                            i5 = this.zzH.zze;
                                            if (i5 != 4) {
                                                zzQ(jUptimeMillis);
                                            }
                                            Trace.endSection();
                                            z = true;
                                            zzC();
                                            return z;
                                        }
                                        zzQ(jUptimeMillis);
                                    }
                                    z = z2;
                                } catch (zzjd e) {
                                    e = e;
                                    if (e.zzc == 1 && (zzlvVarZzn = this.zzs.zzn()) != null && e.zzh == null) {
                                        e = e.zzd(zzlvVarZzn.zzg.zza);
                                    }
                                    if (e.zzc == 1 || (zzwtVar = e.zzh) == null) {
                                        zzjdVar = this.zzY;
                                        if (zzjdVar != null) {
                                            zzjdVar.addSuppressed(e);
                                            e = this.zzY;
                                        }
                                        if (e.zzc == 1) {
                                            zzlyVar = this.zzs;
                                            if (zzlyVar.zzm() != zzlyVar.zzn()) {
                                                while (zzlyVar.zzm() != zzlyVar.zzn()) {
                                                    zzlyVar.zzr();
                                                }
                                                zzlv zzlvVarZzm4 = zzlyVar.zzm();
                                                zzlvVarZzm4.getClass();
                                                zzC();
                                                zzlw zzlwVar = zzlvVarZzm4.zzg;
                                                zzwt zzwtVar2 = zzlwVar.zza;
                                                long j3 = zzlwVar.zzb;
                                                this.zzH = zzap(zzwtVar2, j3, zzlwVar.zzc, j3, true, 0);
                                            }
                                        }
                                        if (e.zzi || !(this.zzY == null || (i3 = e.zza) == 5004 || i3 == 5003)) {
                                            zzef.zzf("ExoPlayerImplInternal", str2, e);
                                            z = true;
                                            zzW(true, false);
                                            this.zzH = this.zzH.zzf(e);
                                        } else {
                                            zzef.zzd("ExoPlayerImplInternal", "Recoverable renderer error", e);
                                            if (this.zzY == null) {
                                                this.zzY = e;
                                            }
                                            zzdy zzdyVar = this.zzi;
                                            zzdyVar.zzg(zzdyVar.zzd(25, e));
                                            z = true;
                                        }
                                    } else {
                                        int i11 = e.zze;
                                        zzly zzlyVar3 = this.zzs;
                                        if (zzlyVar3.zzo() != null && zzlyVar3.zzo().zzg.zza.equals(zzwtVar) && this.zzb[i11].zzq(zzlyVar3.zzo())) {
                                            this.zzac = true;
                                            zzab();
                                            zzlv zzlvVarZzo = zzlyVar3.zzo();
                                            zzlv zzlvVarZzm5 = zzlyVar3.zzm();
                                            if (zzlyVar3.zzm() != zzlvVarZzo) {
                                                while (zzlvVarZzm5 != null && zzlvVarZzm5.zzp() != zzlvVarZzo) {
                                                    zzlvVarZzm5 = zzlvVarZzm5.zzp();
                                                }
                                            }
                                            zzlyVar3.zzs(zzlvVarZzm5);
                                            if (this.zzH.zze != 4) {
                                                zzan();
                                                this.zzi.zzh(2);
                                            }
                                        } else {
                                            zzjdVar = this.zzY;
                                            if (zzjdVar != null) {
                                                zzjdVar.addSuppressed(e);
                                                e = this.zzY;
                                            }
                                            if (e.zzc == 1) {
                                                zzlyVar = this.zzs;
                                                if (zzlyVar.zzm() != zzlyVar.zzn()) {
                                                    while (zzlyVar.zzm() != zzlyVar.zzn()) {
                                                        zzlyVar.zzr();
                                                    }
                                                    zzlv zzlvVarZzm6 = zzlyVar.zzm();
                                                    zzlvVarZzm6.getClass();
                                                    zzC();
                                                    zzlw zzlwVar2 = zzlvVarZzm6.zzg;
                                                    zzwt zzwtVar3 = zzlwVar2.zza;
                                                    long j4 = zzlwVar2.zzb;
                                                    this.zzH = zzap(zzwtVar3, j4, zzlwVar2.zzc, j4, true, 0);
                                                }
                                            }
                                            if (e.zzi) {
                                            }
                                            zzef.zzf("ExoPlayerImplInternal", str2, e);
                                            z = true;
                                            zzW(true, false);
                                            this.zzH = this.zzH.zzf(e);
                                        }
                                        z = true;
                                    }
                                }
                                zzC();
                                return z;
                            case 3:
                                z2 = true;
                                zzR((zzlm) message.obj);
                                z = z2;
                                zzC();
                                return z;
                            case 4:
                                z2 = true;
                                zzM((zzav) message.obj);
                                zzal(this.zzo.zzj(), true);
                                z = z2;
                                zzC();
                                return z;
                            case 5:
                                z2 = true;
                                this.zzB = (zznb) message.obj;
                                z = z2;
                                zzC();
                                return z;
                            case 6:
                                z2 = true;
                                zzW(false, true);
                                z = z2;
                                zzC();
                                return z;
                            case 7:
                                zzdr zzdrVar = (zzdr) message.obj;
                                try {
                                    zzX(true, false, true, false);
                                    int i12 = 0;
                                    while (true) {
                                        zzmx[] zzmxVarArr3 = this.zzb;
                                        if (i12 >= 2) {
                                            this.zzg.zzd(this.zzv);
                                            this.zzz.zzd();
                                            this.zze.zzb();
                                            zzB(1);
                                            return true;
                                        }
                                        this.zzc[i12].zzw();
                                        zzmxVarArr3[i12].zzI();
                                        i12++;
                                    }
                                } finally {
                                    this.zzi.zzl(null);
                                    this.zzj.zzb();
                                    zzdrVar.zza();
                                }
                                break;
                            case 8:
                                try {
                                    zzwr zzwrVar = (zzwr) message.obj;
                                    zzly zzlyVar4 = this.zzs;
                                    if (zzlyVar4.zzd(zzwrVar)) {
                                        zzlv zzlvVarZzk2 = zzlyVar4.zzk();
                                        if (zzlvVarZzk2 == null) {
                                            throw null;
                                        }
                                        zzlv zzlvVar = zzlvVarZzk2;
                                        if (!zzlvVarZzk2.zze) {
                                            float f = this.zzo.zzj().zzb;
                                            zzml zzmlVar3 = this.zzH;
                                            zzlvVarZzk2.zzh(f, zzmlVar3.zza, zzmlVar3.zzl);
                                        }
                                        zzax(zzlvVarZzk2.zzg.zza, zzlvVarZzk2.zzq(), zzlvVarZzk2.zzr());
                                        if (zzlvVarZzk2 == zzlyVar4.zzm()) {
                                            zzU(zzlvVarZzk2.zzg.zzb, true);
                                            zzaq();
                                            zzlvVarZzk2.zzh = true;
                                            zzml zzmlVar4 = this.zzH;
                                            try {
                                                zzwt zzwtVar4 = zzmlVar4.zzb;
                                                long j5 = zzlvVarZzk2.zzg.zzb;
                                                z2 = true;
                                                this.zzH = zzap(zzwtVar4, j5, zzmlVar4.zzc, j5, false, 5);
                                            } catch (zzat e2) {
                                                e = e2;
                                                if (e.zzb == 1) {
                                                    i2 = 1000;
                                                } else if (true != e.zza) {
                                                    i2 = PlaybackException.ERROR_CODE_PARSING_CONTAINER_UNSUPPORTED;
                                                } else {
                                                    i2 = PlaybackException.ERROR_CODE_PARSING_CONTAINER_MALFORMED;
                                                }
                                                zzA(e, i2);
                                                z = true;
                                            } catch (zzhj e3) {
                                                e = e3;
                                                zzA(e, e.zza);
                                                z = true;
                                            } catch (zzjd e4) {
                                                e = e4;
                                                if (e.zzc == 1) {
                                                    e = e.zzd(zzlvVarZzn.zzg.zza);
                                                }
                                                if (e.zzc == 1) {
                                                    zzjdVar = this.zzY;
                                                    if (zzjdVar != null) {
                                                        zzjdVar.addSuppressed(e);
                                                        e = this.zzY;
                                                    }
                                                    if (e.zzc == 1) {
                                                        zzlyVar = this.zzs;
                                                        if (zzlyVar.zzm() != zzlyVar.zzn()) {
                                                            while (zzlyVar.zzm() != zzlyVar.zzn()) {
                                                                zzlyVar.zzr();
                                                            }
                                                            zzlv zzlvVarZzm7 = zzlyVar.zzm();
                                                            zzlvVarZzm7.getClass();
                                                            zzC();
                                                            zzlw zzlwVar3 = zzlvVarZzm7.zzg;
                                                            zzwt zzwtVar5 = zzlwVar3.zza;
                                                            long j6 = zzlwVar3.zzb;
                                                            this.zzH = zzap(zzwtVar5, j6, zzlwVar3.zzc, j6, true, 0);
                                                        }
                                                    }
                                                    if (e.zzi) {
                                                    }
                                                    zzef.zzf("ExoPlayerImplInternal", str2, e);
                                                    z = true;
                                                    zzW(true, false);
                                                    this.zzH = this.zzH.zzf(e);
                                                } else {
                                                    zzjdVar = this.zzY;
                                                    if (zzjdVar != null) {
                                                        zzjdVar.addSuppressed(e);
                                                        e = this.zzY;
                                                    }
                                                    if (e.zzc == 1) {
                                                        zzlyVar = this.zzs;
                                                        if (zzlyVar.zzm() != zzlyVar.zzn()) {
                                                            while (zzlyVar.zzm() != zzlyVar.zzn()) {
                                                                zzlyVar.zzr();
                                                            }
                                                            zzlv zzlvVarZzm8 = zzlyVar.zzm();
                                                            zzlvVarZzm8.getClass();
                                                            zzC();
                                                            zzlw zzlwVar4 = zzlvVarZzm8.zzg;
                                                            zzwt zzwtVar6 = zzlwVar4.zza;
                                                            long j7 = zzlwVar4.zzb;
                                                            this.zzH = zzap(zzwtVar6, j7, zzlwVar4.zzc, j7, true, 0);
                                                        }
                                                    }
                                                    if (e.zzi) {
                                                    }
                                                    zzef.zzf("ExoPlayerImplInternal", str2, e);
                                                    z = true;
                                                    zzW(true, false);
                                                    this.zzH = this.zzH.zzf(e);
                                                }
                                            } catch (zzto e5) {
                                                e = e5;
                                                zzA(e, e.zza);
                                                z = true;
                                            } catch (zzvt e6) {
                                                e = e6;
                                                zzA(e, 1002);
                                                z = true;
                                            } catch (IOException e7) {
                                                e = e7;
                                                zzA(e, 2000);
                                                z = true;
                                            } catch (RuntimeException e8) {
                                                e = e8;
                                                if (e instanceof IllegalStateException) {
                                                    i = 1004;
                                                } else {
                                                    i = 1004;
                                                }
                                                zzjd zzjdVarZzc = zzjd.zzc(e, i);
                                                zzef.zzf("ExoPlayerImplInternal", "Playback error", zzjdVarZzc);
                                                zzW(true, false);
                                                this.zzH = this.zzH.zzf(zzjdVarZzc);
                                                z = true;
                                            }
                                        } else {
                                            z2 = true;
                                        }
                                        zzan();
                                        break;
                                        if (e.zzb == 1) {
                                            i2 = 1000;
                                        } else if (true != e.zza) {
                                            i2 = PlaybackException.ERROR_CODE_PARSING_CONTAINER_UNSUPPORTED;
                                        } else {
                                            i2 = PlaybackException.ERROR_CODE_PARSING_CONTAINER_MALFORMED;
                                        }
                                        zzA(e, i2);
                                        z = true;
                                        zzC();
                                        return z;
                                    }
                                    z2 = true;
                                    zzlv zzlvVarZzu = zzlyVar4.zzu(zzwrVar);
                                    if (zzlvVarZzu != null) {
                                        zzgsj.zzi(!zzlvVarZzu.zze);
                                        float f2 = this.zzo.zzj().zzb;
                                        zzml zzmlVar5 = this.zzH;
                                        zzlvVarZzu.zzh(f2, zzmlVar5.zza, zzmlVar5.zzl);
                                        if (zzlyVar4.zze(zzwrVar)) {
                                            zzaj();
                                        }
                                    }
                                    z = z2;
                                } catch (zzat e9) {
                                    e = e9;
                                } catch (zzhj e10) {
                                    e = e10;
                                } catch (zzjd e11) {
                                    e = e11;
                                } catch (zzto e12) {
                                    e = e12;
                                } catch (zzvt e13) {
                                    e = e13;
                                } catch (IOException e14) {
                                    e = e14;
                                } catch (RuntimeException e15) {
                                    e = e15;
                                }
                                zzC();
                                return z;
                            case 9:
                                zzwr zzwrVar2 = (zzwr) message.obj;
                                zzly zzlyVar5 = this.zzs;
                                if (zzlyVar5.zzd(zzwrVar2)) {
                                    zzlyVar5.zzf(this.zzU);
                                    zzan();
                                } else if (zzlyVar5.zze(zzwrVar2)) {
                                    zzaj();
                                }
                                z = true;
                                zzC();
                                return z;
                            case 10:
                                zzad();
                                z = true;
                                zzC();
                                return z;
                            case 11:
                                int i13 = message.arg1;
                                this.zzP = i13;
                                int iZza = this.zzs.zza(this.zzH.zza, i13);
                                if ((iZza & 1) != 0) {
                                    zzI(true);
                                } else if ((iZza & 2) != 0) {
                                    zzab();
                                }
                                zzat(false);
                                z = true;
                                zzC();
                                return z;
                            case 12:
                                boolean z12 = message.arg1 != 0;
                                this.zzQ = z12;
                                int iZzb = this.zzs.zzb(this.zzH.zza, z12);
                                if ((iZzb & 1) != 0) {
                                    zzI(true);
                                } else if ((iZzb & 2) != 0) {
                                    zzab();
                                }
                                zzat(false);
                                z = true;
                                zzC();
                                return z;
                            case 13:
                                boolean z13 = message.arg1 != 0;
                                zzdr zzdrVar2 = (zzdr) message.obj;
                                if (this.zzR != z13) {
                                    this.zzR = z13;
                                    if (!z13) {
                                        zzmx[] zzmxVarArr4 = this.zzb;
                                        for (int i14 = 0; i14 < 2; i14++) {
                                            zzmxVarArr4[i14].zzG();
                                        }
                                    }
                                }
                                if (zzdrVar2 != null) {
                                    zzdrVar2.zza();
                                }
                                z = true;
                                zzC();
                                return z;
                            case 14:
                                zzmp zzmpVar = (zzmp) message.obj;
                                if (zzmpVar.zzf() == this.zzk) {
                                    zzaF(zzmpVar);
                                    int i15 = this.zzH.zze;
                                    if (i15 == 3 || i15 == 2) {
                                        this.zzi.zzh(2);
                                    }
                                } else {
                                    this.zzi.zzd(15, zzmpVar).zza();
                                }
                                z = true;
                                zzC();
                                return z;
                            case 15:
                                final zzmp zzmpVar2 = (zzmp) message.obj;
                                Looper looperZzf = zzmpVar2.zzf();
                                if (looperZzf.getThread().isAlive()) {
                                    this.zzq.zzd(looperZzf, null).zzm(new Runnable(this) { // from class: com.google.android.gms.internal.ads.zzlf
                                        @Override // java.lang.Runnable
                                        public final /* synthetic */ void run() {
                                            zzln.zzz(zzmpVar2);
                                        }
                                    });
                                } else {
                                    zzef.zzc("TAG", "Trying to send message on a dead thread.");
                                    zzmpVar2.zzi(false);
                                }
                                z = true;
                                zzC();
                                return z;
                            case 16:
                                zzal((zzav) message.obj, false);
                                z = true;
                                zzC();
                                return z;
                            case 17:
                                zzlh zzlhVar = (zzlh) message.obj;
                                this.zzI.zza(1);
                                if (zzlhVar.zzb() != -1) {
                                    this.zzT = new zzlm(new zzmr(zzlhVar.zza(), zzlhVar.zzd()), zzlhVar.zzb(), zzlhVar.zzc());
                                }
                                zzaf(this.zzt.zzl(zzlhVar.zza(), zzlhVar.zzd()), false);
                                z = true;
                                zzC();
                                return z;
                            case 18:
                                zzlh zzlhVar2 = (zzlh) message.obj;
                                int iZzc = message.arg1;
                                this.zzI.zza(1);
                                zzmk zzmkVar = this.zzt;
                                if (iZzc == -1) {
                                    iZzc = zzmkVar.zzc();
                                }
                                zzaf(zzmkVar.zzm(iZzc, zzlhVar2.zza(), zzlhVar2.zzd()), false);
                                z = true;
                                zzC();
                                return z;
                            case 19:
                                zzli zzliVar = (zzli) message.obj;
                                this.zzI.zza(1);
                                zzmk zzmkVar2 = this.zzt;
                                int i16 = zzliVar.zza;
                                int i17 = zzliVar.zzb;
                                int i18 = zzliVar.zzc;
                                zzyo zzyoVar = zzliVar.zzd;
                                zzaf(zzmkVar2.zzo(0, 0, 0, null), false);
                                z = true;
                                zzC();
                                return z;
                            case 20:
                                int i19 = message.arg1;
                                int i20 = message.arg2;
                                zzyo zzyoVar2 = (zzyo) message.obj;
                                this.zzI.zza(1);
                                zzaf(this.zzt.zzn(i19, i20, zzyoVar2), false);
                                z = true;
                                zzC();
                                return z;
                            case 21:
                                zzyo zzyoVar3 = (zzyo) message.obj;
                                this.zzI.zza(1);
                                zzaf(this.zzt.zzp(zzyoVar3), false);
                                z = true;
                                zzC();
                                return z;
                            case 22:
                                zzaf(this.zzt.zzh(), true);
                                z = true;
                                zzC();
                                return z;
                            case 23:
                                this.zzK = message.arg1 != 0;
                                zzak();
                                if (this.zzL) {
                                    zzly zzlyVar6 = this.zzs;
                                    if (zzlyVar6.zzn() != zzlyVar6.zzm()) {
                                        zzI(true);
                                        zzat(false);
                                    }
                                }
                                z = true;
                                zzC();
                                return z;
                            case 24:
                            default:
                                return false;
                            case 25:
                                zzac();
                                z = true;
                                zzC();
                                return z;
                            case 26:
                                zzac();
                                z = true;
                                zzC();
                                return z;
                            case 27:
                                int i21 = message.arg1;
                                int i22 = message.arg2;
                                List list = (List) message.obj;
                                this.zzI.zza(1);
                                zzaf(this.zzt.zza(i21, i22, list), false);
                                z = true;
                                zzC();
                                return z;
                            case 28:
                                zzjn zzjnVar = (zzjn) message.obj;
                                this.zzaa = zzjnVar;
                                this.zzs.zzc(this.zzH.zza, zzjnVar);
                                z = true;
                                zzC();
                                return z;
                            case 29:
                                this.zzI.zza(1);
                                zzX(false, false, false, true);
                                this.zzg.zza(this.zzv);
                                zzB(true != this.zzH.zza.zzg() ? 2 : 4);
                                zzF();
                                this.zzt.zzd(this.zzh.zze());
                                this.zzi.zzh(2);
                                z = true;
                                zzC();
                                return z;
                            case 30:
                                Pair pair = (Pair) message.obj;
                                Object obj = pair.first;
                                zzdr zzdrVar3 = (zzdr) pair.second;
                                zzmx[] zzmxVarArr5 = this.zzb;
                                for (int i23 = 0; i23 < 2; i23++) {
                                    zzmxVarArr5[i23].zzJ(obj);
                                }
                                int i24 = this.zzH.zze;
                                if (i24 == 3 || i24 == 2) {
                                    this.zzi.zzh(2);
                                }
                                if (zzdrVar3 != null) {
                                    zzdrVar3.zza();
                                }
                                z = true;
                                zzC();
                                return z;
                            case 31:
                                zzd zzdVar2 = (zzd) message.obj;
                                int i25 = message.arg1;
                                this.zze.zze(zzdVar2);
                                zzcd zzcdVar = this.zzz;
                                if (i25 != 0) {
                                    zzdVar = zzdVar2;
                                }
                                zzcdVar.zzb(zzdVar);
                                zzF();
                                z = true;
                                zzC();
                                return z;
                            case 32:
                                zzD(((Float) message.obj).floatValue());
                                z = true;
                                zzC();
                                return z;
                            case 33:
                                int i26 = message.arg1;
                                zzml zzmlVar6 = this.zzH;
                                zzH(zzmlVar6.zzl, i26, zzmlVar6.zzn, zzmlVar6.zzm);
                                z = true;
                                zzC();
                                return z;
                            case 34:
                                zzD(this.zzad);
                                z = true;
                                zzC();
                                return z;
                            case 35:
                                zzacz zzaczVar = (zzacz) message.obj;
                                zzmx[] zzmxVarArr6 = this.zzb;
                                for (int i27 = 0; i27 < 2; i27++) {
                                    zzmxVarArr6[i27].zzK(zzaczVar);
                                }
                                z = true;
                                zzC();
                                return z;
                            case 36:
                                boolean zBooleanValue = ((Boolean) message.obj).booleanValue();
                                if (!zBooleanValue) {
                                    if (this.zzF != null && this.zzE && !this.zzi.zzb(37)) {
                                        this.zzG++;
                                    }
                                    final int i28 = this.zzG;
                                    if (i28 > 0) {
                                        this.zzx.zzm(new Runnable() { // from class: com.google.android.gms.internal.ads.zzle
                                            @Override // java.lang.Runnable
                                            public final /* synthetic */ void run() {
                                                this.zza.zzv(i28);
                                            }
                                        });
                                    }
                                    this.zzG = 0;
                                    this.zzE = false;
                                    this.zzi.zzk(37);
                                    zzlm zzlmVar = this.zzF;
                                    if (zzlmVar != null) {
                                        zzR(zzlmVar);
                                        this.zzF = null;
                                        this.zzE = false;
                                    }
                                }
                                this.zzD = zBooleanValue;
                                zzV();
                                z = true;
                                zzC();
                                return z;
                            case 37:
                                this.zzE = false;
                                zzlm zzlmVar2 = this.zzF;
                                if (zzlmVar2 != null) {
                                    zzR(zzlmVar2);
                                    this.zzF = null;
                                }
                                z = true;
                                zzC();
                                return z;
                            case 38:
                                this.zzC = (zzna) message.obj;
                                zzV();
                                z = true;
                                zzC();
                                return z;
                        }
                    } catch (zzjd e16) {
                        e = e16;
                        str2 = str;
                    } catch (RuntimeException e17) {
                        e = e17;
                        if ((e instanceof IllegalStateException) || (e instanceof IllegalArgumentException)) {
                            i = 1004;
                        } else {
                            i = 1000;
                        }
                        zzjd zzjdVarZzc2 = zzjd.zzc(e, i);
                        zzef.zzf("ExoPlayerImplInternal", "Playback error", zzjdVarZzc2);
                        zzW(true, false);
                        this.zzH = this.zzH.zzf(zzjdVarZzc2);
                    }
                } catch (zzjd e18) {
                    e = e18;
                }
            } catch (RuntimeException e19) {
                e = e19;
            }
        } catch (zzat e20) {
            e = e20;
        } catch (zzhj e21) {
            e = e21;
        } catch (zzto e22) {
            e = e22;
        } catch (zzvt e23) {
            e = e23;
        } catch (IOException e24) {
            e = e24;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzcc
    public final void zza(float f) {
        this.zzi.zzh(34);
    }

    @Override // com.google.android.gms.internal.ads.zzcc
    public final void zzb(int i) {
        this.zzi.zze(33, i, 0).zza();
    }

    @Override // com.google.android.gms.internal.ads.zzja
    public final void zzc(zzav zzavVar) {
        this.zzi.zzd(16, zzavVar).zza();
    }

    @Override // com.google.android.gms.internal.ads.zzacz
    public final void zzcS(long j, long j2, zzv zzvVar, MediaFormat mediaFormat) {
        if (this.zzE) {
            this.zzi.zzc(37).zza();
        }
    }

    public final void zzd() {
        this.zzi.zzc(29).zza();
    }

    public final void zze(boolean z, int i, int i2) {
        this.zzi.zze(1, z ? 1 : 0, (i2 << 4) | 1).zza();
    }

    public final void zzf(zzbf zzbfVar, int i, long j) {
        this.zzi.zzd(3, new zzlm(zzbfVar, i, j)).zza();
    }

    public final void zzg(zzna zznaVar) {
        this.zzi.zzd(38, zznaVar).zza();
    }

    public final void zzh() {
        this.zzi.zzc(6).zza();
    }

    public final void zzi(zzd zzdVar, boolean z) {
        this.zzi.zzf(31, 0, 0, zzdVar).zza();
    }

    public final void zzj(float f) {
        this.zzi.zzd(32, Float.valueOf(f)).zza();
    }

    @Override // com.google.android.gms.internal.ads.zzmn
    public final void zzk(zzmp zzmpVar) {
        if (!this.zzJ && this.zzk.getThread().isAlive()) {
            this.zzi.zzd(14, zzmpVar).zza();
        } else {
            zzef.zzc("ExoPlayerImplInternal", "Ignoring messages sent after release.");
            zzmpVar.zzi(false);
        }
    }

    public final boolean zzl(Object obj, long j) {
        if (this.zzJ || !this.zzk.getThread().isAlive()) {
            return true;
        }
        zzdr zzdrVar = new zzdr(this.zzq);
        this.zzi.zzd(30, new Pair(obj, zzdrVar)).zza();
        if (j != -9223372036854775807L) {
            return zzdrVar.zze(j);
        }
        return true;
    }

    public final boolean zzm() {
        if (this.zzJ || !this.zzk.getThread().isAlive()) {
            return true;
        }
        this.zzJ = true;
        zzdr zzdrVar = new zzdr(this.zzq);
        this.zzi.zzd(7, zzdrVar).zza();
        return zzdrVar.zze(this.zzu);
    }

    public final Looper zzn() {
        return this.zzk;
    }

    @Override // com.google.android.gms.internal.ads.zzmj
    public final void zzo() {
        zzdy zzdyVar = this.zzi;
        zzdyVar.zzk(2);
        zzdyVar.zzh(22);
    }

    @Override // com.google.android.gms.internal.ads.zzwq
    public final void zzp(zzwr zzwrVar) {
        this.zzi.zzd(8, zzwrVar).zza();
    }

    @Override // com.google.android.gms.internal.ads.zzaar
    public final void zzq() {
        this.zzi.zzh(10);
    }

    @Override // com.google.android.gms.internal.ads.zzym
    public final /* bridge */ /* synthetic */ void zzs(zzyn zzynVar) {
        this.zzi.zzd(9, (zzwr) zzynVar).zza();
    }

    final /* synthetic */ zzlv zzt(zzlw zzlwVar, long j) {
        zzaaw zzaawVarZze = this.zzg.zze(this.zzv);
        long j2 = this.zzaa.zzb;
        zzaat zzaatVar = this.zzf;
        zzmk zzmkVar = this.zzt;
        return new zzlv(this.zzc, j, this.zze, zzaawVarZze, zzmkVar, zzlwVar, zzaatVar, -9223372036854775807L);
    }

    final /* synthetic */ void zzu(int i, boolean z) {
        this.zzw.zzB(i, this.zzb[i].zze(), z);
    }

    final /* synthetic */ void zzv(int i) {
        this.zzw.zzW(i);
    }

    final /* synthetic */ zzdy zzx() {
        return this.zzi;
    }

    public final void zzy(List list, int i, long j, zzyo zzyoVar) {
        this.zzi.zzd(17, new zzlh(list, zzyoVar, i, j, null)).zza();
    }
}
