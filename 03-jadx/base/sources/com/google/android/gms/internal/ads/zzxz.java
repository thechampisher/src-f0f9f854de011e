package com.google.android.gms.internal.ads;

import android.net.Uri;
import android.os.Handler;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.Map;
import org.checkerframework.checker.nullness.qual.EnsuresNonNull;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzxz implements zzwr, zzafi, zzabg, zzabl, zzyj {
    private static final Map zzb;
    private static final zzv zzc;
    private boolean zzA;
    private zzxy zzB;
    private zzagj zzC;
    private long zzD;
    private boolean zzE;
    private boolean zzG;
    private boolean zzH;
    private boolean zzI;
    private int zzJ;
    private boolean zzK;
    private long zzL;
    private boolean zzN;
    private int zzO;
    private boolean zzP;
    private boolean zzQ;
    private final Uri zzd;
    private final zzhi zze;
    private final zztw zzf;
    private final zzxd zzg;
    private final zztr zzh;
    private final zzxr zzi;
    private final zzaaw zzj;
    private final long zzk;
    private final long zzl;
    private final zzxm zzn;
    private zzwq zzs;
    private zzain zzt;
    private boolean zzx;
    private boolean zzy;
    private boolean zzz;
    private final zzabo zzm = new zzabo("ProgressiveMediaPeriod");
    private final zzdr zzo = new zzdr(zzdo.zza);
    private final Runnable zzp = new Runnable() { // from class: com.google.android.gms.internal.ads.zzxv
        @Override // java.lang.Runnable
        public final /* synthetic */ void run() {
            this.zza.zzD();
        }
    };
    private final Runnable zzq = new Runnable() { // from class: com.google.android.gms.internal.ads.zzxs
        @Override // java.lang.Runnable
        public final /* synthetic */ void run() {
            this.zza.zzE();
        }
    };
    private final Handler zzr = zzfk.zzc(null);
    private zzxx[] zzw = new zzxx[0];
    private zzyk[] zzv = new zzyk[0];
    private zzxp[] zzu = new zzxp[0];
    private long zzM = -9223372036854775807L;
    private int zzF = 1;

    static {
        HashMap map = new HashMap();
        map.put("Icy-MetaData", "1");
        zzb = Collections.unmodifiableMap(map);
        zzt zztVar = new zzt();
        zztVar.zza("icy");
        zztVar.zzn("application/x-icy");
        zzc = zztVar.zzN();
    }

    public zzxz(Uri uri, zzhi zzhiVar, zzxm zzxmVar, zztw zztwVar, zztr zztrVar, zzabf zzabfVar, zzxd zzxdVar, zzxr zzxrVar, zzaaw zzaawVar, String str, int i, boolean z, int i2, zzv zzvVar, long j, zzabu zzabuVar) {
        this.zzd = uri;
        this.zze = zzhiVar;
        this.zzf = zztwVar;
        this.zzh = zztrVar;
        this.zzg = zzxdVar;
        this.zzi = zzxrVar;
        this.zzj = zzaawVar;
        this.zzk = i;
        this.zzn = zzxmVar;
        this.zzl = j;
    }

    private final void zzR(int i) {
        zzaa();
        zzxy zzxyVar = this.zzB;
        boolean[] zArr = zzxyVar.zzd;
        if (zArr[i]) {
            return;
        }
        zzv zzvVarZza = zzxyVar.zza.zza(i).zza(0);
        this.zzg.zzh(new zzwp(1, zzas.zzf(zzvVarZza.zzo), zzvVarZza, 0, null, zzfk.zzp(this.zzL), -9223372036854775807L));
        zArr[i] = true;
    }

    private final void zzS(int i) {
        zzaa();
        if (this.zzN) {
            if ((!this.zzz || this.zzB.zzb[i]) && !this.zzv[i].zzq(false)) {
                this.zzM = 0L;
                this.zzN = false;
                this.zzH = true;
                this.zzL = 0L;
                this.zzO = 0;
                for (zzyk zzykVar : this.zzv) {
                    zzykVar.zzg(false);
                }
                zzwq zzwqVar = this.zzs;
                zzwqVar.getClass();
                zzwqVar.zzs(this);
            }
        }
    }

    private final boolean zzT() {
        return this.zzH || zzZ();
    }

    private final zzags zzU(zzxx zzxxVar) {
        int length = this.zzv.length;
        for (int i = 0; i < length; i++) {
            if (zzxxVar.equals(this.zzw[i])) {
                return this.zzv[i];
            }
        }
        if (this.zzx) {
            int i2 = zzxxVar.zza;
            StringBuilder sb = new StringBuilder(String.valueOf(i2).length() + 55);
            sb.append("Extractor added new track (id=");
            sb.append(i2);
            sb.append(") after finishing tracks.");
            zzef.zzc("ProgressiveMediaPeriod", sb.toString());
            return new zzafc();
        }
        zzyk zzykVar = new zzyk(this.zzj, this.zzf, this.zzh);
        zzxp zzxpVar = new zzxp(zzykVar);
        zzykVar.zzy(this);
        int i3 = length + 1;
        zzxx[] zzxxVarArr = (zzxx[]) Arrays.copyOf(this.zzw, i3);
        zzxxVarArr[length] = zzxxVar;
        String str = zzfk.zza;
        this.zzw = zzxxVarArr;
        zzyk[] zzykVarArr = (zzyk[]) Arrays.copyOf(this.zzv, i3);
        zzykVarArr[length] = zzykVar;
        this.zzv = zzykVarArr;
        zzxp[] zzxpVarArr = (zzxp[]) Arrays.copyOf(this.zzu, i3);
        zzxpVarArr[length] = zzxpVar;
        this.zzu = zzxpVarArr;
        return zzxpVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: zzV, reason: merged with bridge method [inline-methods] */
    public final void zzD() {
        int i;
        if (this.zzQ || this.zzy || !this.zzx || this.zzC == null) {
            return;
        }
        for (zzyk zzykVar : this.zzv) {
            if (zzykVar.zzn() == null) {
                return;
            }
        }
        this.zzo.zzb();
        int length = this.zzv.length;
        zzbg[] zzbgVarArr = new zzbg[length];
        boolean[] zArr = new boolean[length];
        for (int i2 = 0; i2 < length; i2++) {
            zzv zzvVarZzn = this.zzv[i2].zzn();
            zzvVarZzn.getClass();
            String str = zzvVarZzn.zzo;
            boolean zZza = zzas.zza(str);
            boolean z = zZza || zzas.zzb(str);
            zArr[i2] = z;
            this.zzz = z | this.zzz;
            this.zzA = this.zzl != -9223372036854775807L && length == 1 && zzas.zzc(str);
            zzain zzainVar = this.zzt;
            if (zzainVar != null) {
                if (zZza || this.zzw[i2].zzb) {
                    zzap zzapVar = zzvVarZzn.zzl;
                    zzap zzapVar2 = zzapVar == null ? new zzap(-9223372036854775807L, zzainVar) : zzapVar.zzg(zzainVar);
                    zzt zztVarZza = zzvVarZzn.zza();
                    zztVarZza.zzl(zzapVar2);
                    zzvVarZzn = zztVarZza.zzN();
                }
                if (zZza && zzvVarZzn.zzh == -1 && zzvVarZzn.zzi == -1 && (i = zzainVar.zza) != -1) {
                    zzt zztVarZza2 = zzvVarZzn.zza();
                    zztVarZza2.zzi(i);
                    zzvVarZzn = zztVarZza2.zzN();
                }
            }
            zzv zzvVarZzb = zzvVarZzn.zzb(this.zzf.zzb(zzvVarZzn));
            zzbgVarArr[i2] = new zzbg(Integer.toString(i2), zzvVarZzb);
            this.zzI = zzvVarZzb.zzu | this.zzI;
        }
        this.zzB = new zzxy(new zzyw(zzbgVarArr), zArr);
        if (this.zzA && this.zzD == -9223372036854775807L) {
            this.zzD = this.zzl;
            this.zzC = new zzxn(this, this.zzC);
        }
        this.zzi.zzb(this.zzD, this.zzC, this.zzE);
        this.zzy = true;
        zzwq zzwqVar = this.zzs;
        zzwqVar.getClass();
        zzwqVar.zzp(this);
    }

    private final void zzW() {
        zzxq zzxqVar = new zzxq(this, this.zzd, this.zze, this.zzn, this, this.zzo);
        if (this.zzy) {
            zzgsj.zzi(zzZ());
            long j = this.zzD;
            if (j != -9223372036854775807L && this.zzM > j) {
                this.zzP = true;
                this.zzM = -9223372036854775807L;
                return;
            }
            zzagj zzagjVar = this.zzC;
            zzagjVar.getClass();
            zzxqVar.zzd(zzagjVar.zzc(this.zzM).zza.zzc, this.zzM);
            for (zzyk zzykVar : this.zzv) {
                zzykVar.zzh(this.zzM);
            }
            this.zzM = -9223372036854775807L;
        }
        this.zzO = zzX();
        this.zzm.zzd(zzxqVar, this, zzabf.zza(this.zzF));
    }

    private final int zzX() {
        int iZzi = 0;
        for (zzyk zzykVar : this.zzv) {
            iZzi += zzykVar.zzi();
        }
        return iZzi;
    }

    /* JADX WARN: Code duplicated, block: B:8:0x0018  */
    private final long zzY(boolean z) {
        int i = 0;
        long jMax = Long.MIN_VALUE;
        while (true) {
            zzyk[] zzykVarArr = this.zzv;
            if (i >= zzykVarArr.length) {
                return jMax;
            }
            if (z) {
                jMax = Math.max(jMax, zzykVarArr[i].zzo());
            } else {
                zzxy zzxyVar = this.zzB;
                zzxyVar.getClass();
                if (zzxyVar.zzc[i]) {
                    jMax = Math.max(jMax, zzykVarArr[i].zzo());
                }
            }
            i++;
        }
    }

    private final boolean zzZ() {
        return this.zzM != -9223372036854775807L;
    }

    @EnsuresNonNull({"trackState", "seekMap"})
    private final void zzaa() {
        zzgsj.zzi(this.zzy);
        this.zzB.getClass();
        this.zzC.getClass();
    }

    @Override // com.google.android.gms.internal.ads.zzabg
    public final /* bridge */ /* synthetic */ void zzA(zzabk zzabkVar, long j, long j2, boolean z) {
        zzxq zzxqVar = (zzxq) zzabkVar;
        zzif zzifVarZzf = zzxqVar.zzf();
        zzwk zzwkVar = new zzwk(zzxqVar.zze(), zzxqVar.zzh(), zzifVarZzf.zzg(), zzifVarZzf.zzh(), j, j2, zzifVarZzf.zzf());
        zzxqVar.zze();
        this.zzg.zzf(zzwkVar, new zzwp(1, -1, null, 0, null, zzfk.zzp(zzxqVar.zzg()), zzfk.zzp(this.zzD)));
        if (z) {
            return;
        }
        for (zzyk zzykVar : this.zzv) {
            zzykVar.zzg(false);
        }
        if (this.zzJ > 0) {
            zzwq zzwqVar = this.zzs;
            zzwqVar.getClass();
            zzwqVar.zzs(this);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzabg
    public final /* bridge */ /* synthetic */ void zzB(zzabk zzabkVar, long j, long j2) {
        zzxq zzxqVar = (zzxq) zzabkVar;
        if (this.zzD == -9223372036854775807L && this.zzC != null) {
            long jZzY = zzY(true);
            long j3 = jZzY == Long.MIN_VALUE ? 0L : jZzY + 10000;
            this.zzD = j3;
            this.zzi.zzb(j3, this.zzC, this.zzE);
        }
        zzif zzifVarZzf = zzxqVar.zzf();
        zzwk zzwkVar = new zzwk(zzxqVar.zze(), zzxqVar.zzh(), zzifVarZzf.zzg(), zzifVarZzf.zzh(), j, j2, zzifVarZzf.zzf());
        zzxqVar.zze();
        this.zzg.zze(zzwkVar, new zzwp(1, -1, null, 0, null, zzfk.zzp(zzxqVar.zzg()), zzfk.zzp(this.zzD)));
        this.zzP = true;
        zzwq zzwqVar = this.zzs;
        zzwqVar.getClass();
        zzwqVar.zzs(this);
    }

    @Override // com.google.android.gms.internal.ads.zzabg
    public final /* bridge */ /* synthetic */ void zzC(zzabk zzabkVar, long j, long j2, int i) {
        zzwk zzwkVar;
        zzxq zzxqVar = (zzxq) zzabkVar;
        zzif zzifVarZzf = zzxqVar.zzf();
        if (i == 0) {
            long jZze = zzxqVar.zze();
            zzhm zzhmVarZzh = zzxqVar.zzh();
            zzwkVar = new zzwk(jZze, zzhmVarZzh, zzhmVarZzh.zza, Collections.EMPTY_MAP, j, 0L, 0L);
        } else {
            zzwkVar = new zzwk(zzxqVar.zze(), zzxqVar.zzh(), zzifVarZzf.zzg(), zzifVarZzf.zzh(), j, j2, zzifVarZzf.zzf());
        }
        this.zzg.zzd(zzwkVar, new zzwp(1, -1, null, 0, null, zzfk.zzp(zzxqVar.zzg()), zzfk.zzp(this.zzD)), i);
    }

    final /* synthetic */ void zzG() {
        this.zzK = true;
    }

    final /* synthetic */ void zzH() {
        this.zzr.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzxu
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zzG();
            }
        });
    }

    final /* synthetic */ long zzI(boolean z) {
        return zzY(true);
    }

    final /* synthetic */ long zzL() {
        return this.zzk;
    }

    final /* synthetic */ Runnable zzM() {
        return this.zzq;
    }

    final /* synthetic */ Handler zzN() {
        return this.zzr;
    }

    final /* synthetic */ zzain zzO() {
        return this.zzt;
    }

    final /* synthetic */ void zzP(zzain zzainVar) {
        this.zzt = zzainVar;
    }

    final /* synthetic */ long zzQ() {
        return this.zzD;
    }

    public final void zza() {
        if (this.zzy) {
            for (zzyk zzykVar : this.zzv) {
                zzykVar.zzj();
            }
        }
        this.zzm.zzg(this);
        this.zzr.removeCallbacksAndMessages(null);
        this.zzs = null;
        this.zzQ = true;
    }

    @Override // com.google.android.gms.internal.ads.zzwr
    public final void zzb(zzwq zzwqVar, long j) {
        this.zzs = zzwqVar;
        this.zzo.zza();
        zzW();
    }

    @Override // com.google.android.gms.internal.ads.zzwr
    public final void zzc() throws IOException {
        zzr();
        if (this.zzP && !this.zzy) {
            throw zzat.zzb("Loading finished before preparation is complete.", null);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzwr
    public final zzyw zzd() {
        zzaa();
        return this.zzB.zza;
    }

    @Override // com.google.android.gms.internal.ads.zzwr
    public final long zze(zzaal[] zzaalVarArr, boolean[] zArr, zzyl[] zzylVarArr, boolean[] zArr2, long j) {
        zzaal zzaalVar;
        zzaa();
        zzxy zzxyVar = this.zzB;
        zzyw zzywVar = zzxyVar.zza;
        boolean[] zArr3 = zzxyVar.zzc;
        int i = this.zzJ;
        int i2 = 0;
        for (int i3 = 0; i3 < zzaalVarArr.length; i3++) {
            zzyl zzylVar = zzylVarArr[i3];
            if (zzylVar != null && (zzaalVarArr[i3] == null || !zArr[i3])) {
                int iZza = ((zzxw) zzylVar).zza();
                zzgsj.zzi(zArr3[iZza]);
                this.zzJ--;
                zArr3[iZza] = false;
                zzylVarArr[i3] = null;
            }
        }
        boolean z = !this.zzG ? j == 0 || this.zzA : i != 0;
        for (int i4 = 0; i4 < zzaalVarArr.length; i4++) {
            if (zzylVarArr[i4] == null && (zzaalVar = zzaalVarArr[i4]) != null) {
                zzgsj.zzi(zzaalVar.zze() == 1);
                zzgsj.zzi(zzaalVar.zzf(0) == 0);
                int iZzb = zzywVar.zzb(zzaalVar.zza());
                zzgsj.zzi(!zArr3[iZzb]);
                this.zzJ++;
                zArr3[iZzb] = true;
                this.zzI = zzaalVar.zzc().zzu | this.zzI;
                zzylVarArr[i4] = new zzxw(this, iZzb);
                zArr2[i4] = true;
                if (!z) {
                    zzyk zzykVar = this.zzv[iZzb];
                    z = (zzykVar.zzm() == 0 || zzykVar.zzt(j, true)) ? false : true;
                }
            }
        }
        if (this.zzJ == 0) {
            this.zzN = false;
            this.zzH = false;
            this.zzI = false;
            zzabo zzaboVar = this.zzm;
            if (zzaboVar.zze()) {
                zzyk[] zzykVarArr = this.zzv;
                int length = zzykVarArr.length;
                while (i2 < length) {
                    zzykVarArr[i2].zzx();
                    i2++;
                }
                zzaboVar.zzf();
            } else {
                this.zzP = false;
                for (zzyk zzykVar2 : this.zzv) {
                    zzykVar2.zzg(false);
                }
            }
        } else if (z) {
            j = zzj(j);
            while (i2 < zzylVarArr.length) {
                if (zzylVarArr[i2] != null) {
                    zArr2[i2] = true;
                }
                i2++;
            }
        }
        this.zzG = true;
        return j;
    }

    @Override // com.google.android.gms.internal.ads.zzwr
    public final void zzf(long j, boolean z) {
        if (this.zzA) {
            return;
        }
        zzaa();
        if (zzZ()) {
            return;
        }
        boolean[] zArr = this.zzB.zzc;
        int length = this.zzv.length;
        for (int i = 0; i < length; i++) {
            this.zzv[i].zzw(j, false, zArr[i]);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzwr, com.google.android.gms.internal.ads.zzyn
    public final void zzg(long j) {
    }

    @Override // com.google.android.gms.internal.ads.zzwr
    public final long zzh() {
        if (this.zzI) {
            this.zzI = false;
        } else {
            if (!this.zzH) {
                return -9223372036854775807L;
            }
            if (!this.zzP && zzX() <= this.zzO) {
                return -9223372036854775807L;
            }
            this.zzH = false;
        }
        return this.zzL;
    }

    @Override // com.google.android.gms.internal.ads.zzwr, com.google.android.gms.internal.ads.zzyn
    public final long zzi() {
        long jZzY;
        zzaa();
        if (this.zzP || this.zzJ == 0) {
            return Long.MIN_VALUE;
        }
        if (zzZ()) {
            return this.zzM;
        }
        if (this.zzz) {
            int length = this.zzv.length;
            jZzY = Long.MAX_VALUE;
            for (int i = 0; i < length; i++) {
                zzxy zzxyVar = this.zzB;
                if (zzxyVar.zzb[i] && zzxyVar.zzc[i] && !this.zzv[i].zzp()) {
                    jZzY = Math.min(jZzY, this.zzv[i].zzo());
                }
            }
        } else {
            jZzY = Long.MAX_VALUE;
        }
        if (jZzY == Long.MAX_VALUE) {
            jZzY = zzY(false);
        }
        return jZzY == Long.MIN_VALUE ? this.zzL : jZzY;
    }

    /* JADX WARN: Code duplicated, block: B:37:0x0083  */
    /* JADX WARN: Code duplicated, block: B:39:0x0088 A[LOOP:1: B:38:0x0086->B:39:0x0088, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:42:0x0094  */
    /* JADX WARN: Code duplicated, block: B:44:0x009d A[LOOP:2: B:43:0x009b->B:44:0x009d, LOOP_END] */
    /* JADX WARN: Instruction removed from duplicated block: B:37:0x0083, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:42:0x0094, please report this as an issue */
    @Override // com.google.android.gms.internal.ads.zzwr
    public final long zzj(long j) {
        zzabo zzaboVar;
        int i;
        zzaa();
        boolean[] zArr = this.zzB.zzb;
        if (true != this.zzC.zzb()) {
            j = 0;
        }
        this.zzH = false;
        long j2 = this.zzL;
        this.zzL = j;
        if (zzZ()) {
            this.zzM = j;
            return j;
        }
        if (this.zzF == 7 || !(this.zzP || this.zzm.zze())) {
            this.zzN = false;
            this.zzM = j;
            this.zzP = false;
            this.zzI = false;
            zzaboVar = this.zzm;
            if (zzaboVar.zze()) {
                zzaboVar.zzc();
                for (zzyk zzykVar : this.zzv) {
                    zzykVar.zzg(false);
                }
                break;
            }
            for (zzyk zzykVar2 : this.zzv) {
                zzykVar2.zzx();
            }
            zzaboVar.zzf();
            return j;
        }
        int length = this.zzv.length;
        for (int i2 = 0; i2 < length; i2++) {
            zzyk zzykVar3 = this.zzv[i2];
            if (this.zzu[i2].zzf() && (zzykVar3.zzm() != 0 || j2 != j)) {
                if (!(this.zzA ? zzykVar3.zzs(zzykVar3.zzl()) : zzykVar3.zzt(j, this.zzP)) && (zArr[i2] || !this.zzz)) {
                    this.zzN = false;
                    this.zzM = j;
                    this.zzP = false;
                    this.zzI = false;
                    zzaboVar = this.zzm;
                    if (zzaboVar.zze()) {
                        zzaboVar.zzc();
                        while (i < r2) {
                            zzykVar.zzg(false);
                        }
                        break;
                        break;
                    }
                    while (i < r3) {
                        zzykVar2.zzx();
                    }
                    zzaboVar.zzf();
                    return j;
                }
            }
        }
        return j;
    }

    /* JADX WARN: Code duplicated, block: B:28:0x0065  */
    /* JADX WARN: Code duplicated, block: B:31:0x006c  */
    /* JADX WARN: Code duplicated, block: B:34:0x0071  */
    /* JADX WARN: Code duplicated, block: B:62:0x00b3  */
    /* JADX WARN: Code duplicated, block: B:68:0x00bf  */
    /* JADX WARN: Code duplicated, block: B:76:0x00d8 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:77:0x00da A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:78:0x00db A[RETURN] */
    @Override // com.google.android.gms.internal.ads.zzwr
    public final long zzk(long j, zznb zznbVar) {
        long j2;
        boolean z;
        long j3;
        boolean z2;
        zzaa();
        if (!this.zzC.zzb()) {
            return 0L;
        }
        zzagh zzaghVarZzc = this.zzC.zzc(j);
        zzagk zzagkVar = zzaghVarZzc.zza;
        zzagk zzagkVar2 = zzaghVarZzc.zzb;
        long j4 = zznbVar.zzd;
        if (j4 == 0) {
            if (zznbVar.zze == 0) {
                return j;
            }
            j4 = 0;
        }
        String str = zzfk.zza;
        long j5 = j - j4;
        long j6 = Long.MAX_VALUE;
        long j7 = (((j4 ^ j) > 0L ? 1 : ((j4 ^ j) == 0L ? 0 : -1)) >= 0) | (((j ^ j5) > 0L ? 1 : ((j ^ j5) == 0L ? 0 : -1)) >= 0) ? j5 : ((j5 >>> 63) ^ 1) + Long.MAX_VALUE;
        long j8 = Long.MIN_VALUE;
        if (j7 != Long.MIN_VALUE) {
            if (j7 == Long.MAX_VALUE) {
                if (j5 != Long.MAX_VALUE) {
                    j7 = Long.MIN_VALUE;
                } else {
                    j7 = Long.MAX_VALUE;
                }
            }
        } else if (j5 == Long.MIN_VALUE) {
            j5 = Long.MIN_VALUE;
            if (j7 == Long.MAX_VALUE) {
                if (j5 != Long.MAX_VALUE) {
                    j7 = Long.MIN_VALUE;
                } else {
                    j7 = Long.MAX_VALUE;
                }
            }
        } else {
            j7 = Long.MIN_VALUE;
        }
        long j9 = zznbVar.zze;
        long j10 = j + j9;
        long j11 = (((j ^ j10) > 0L ? 1 : ((j ^ j10) == 0L ? 0 : -1)) >= 0) | (((j9 ^ j) > 0L ? 1 : ((j9 ^ j) == 0L ? 0 : -1)) < 0) ? j10 : ((j10 >>> 63) ^ 1) + Long.MAX_VALUE;
        if (j11 == Long.MIN_VALUE) {
            if (j10 == Long.MIN_VALUE) {
            }
            j2 = zzagkVar.zzb;
            if (j7 <= j2 || j2 > j6) {
                z = false;
            } else {
                z = true;
            }
            j3 = zzagkVar2.zzb;
            z2 = j7 > j3 && j3 <= j6;
            if (!z && z2) {
                if (Math.abs(j2 - j) <= Math.abs(j3 - j)) {
                    return j2;
                }
                return j3;
            }
            if (!z) {
                if (z2) {
                    return j3;
                }
                return j7;
            }
            return j2;
        }
        j8 = j10;
        if (j11 == Long.MAX_VALUE) {
            int i = (j8 > Long.MAX_VALUE ? 1 : (j8 == Long.MAX_VALUE ? 0 : -1));
        } else {
            j6 = j11;
        }
        j2 = zzagkVar.zzb;
        if (j7 <= j2) {
            z = false;
        } else {
            z = false;
        }
        j3 = zzagkVar2.zzb;
        if (j7 > j3) {
        }
        if (!z) {
        }
        if (!z) {
            if (z2) {
                return j3;
            }
            return j7;
        }
        return j2;
    }

    @Override // com.google.android.gms.internal.ads.zzwr, com.google.android.gms.internal.ads.zzyn
    public final long zzl() {
        return zzi();
    }

    @Override // com.google.android.gms.internal.ads.zzwr, com.google.android.gms.internal.ads.zzyn
    public final boolean zzm(zzlt zzltVar) {
        if (this.zzP) {
            return false;
        }
        zzabo zzaboVar = this.zzm;
        if (zzaboVar.zzb() || this.zzN) {
            return false;
        }
        if (this.zzy && this.zzJ == 0) {
            return false;
        }
        boolean zZza = this.zzo.zza();
        if (zzaboVar.zze()) {
            return zZza;
        }
        zzW();
        return true;
    }

    @Override // com.google.android.gms.internal.ads.zzwr, com.google.android.gms.internal.ads.zzyn
    public final boolean zzn() {
        return this.zzm.zze() && this.zzo.zzf();
    }

    @Override // com.google.android.gms.internal.ads.zzabl
    public final void zzo() {
        for (zzyk zzykVar : this.zzv) {
            zzykVar.zzf();
        }
        this.zzn.zzb();
    }

    final boolean zzp(int i) {
        return !zzT() && this.zzv[i].zzq(this.zzP);
    }

    final void zzq(int i) throws IOException {
        this.zzv[i].zzk();
        zzr();
    }

    final void zzr() throws IOException {
        this.zzm.zzh(zzabf.zza(this.zzF));
    }

    final int zzs(int i, zzlp zzlpVar, zzio zzioVar, int i2) {
        if (zzT()) {
            return -3;
        }
        zzR(i);
        int iZzr = this.zzv[i].zzr(zzlpVar, zzioVar, i2, this.zzP);
        if (iZzr == -3) {
            zzS(i);
        }
        return iZzr;
    }

    final int zzt(int i, long j) {
        if (zzT()) {
            return 0;
        }
        zzR(i);
        zzyk zzykVar = this.zzv[i];
        int iZzu = zzykVar.zzu(j, this.zzP);
        zzykVar.zzv(iZzu);
        if (iZzu != 0) {
            return iZzu;
        }
        zzS(i);
        return 0;
    }

    @Override // com.google.android.gms.internal.ads.zzafi
    public final zzags zzu(int i, int i2) {
        return zzU(new zzxx(i, false));
    }

    @Override // com.google.android.gms.internal.ads.zzafi
    public final void zzv() {
        this.zzx = true;
        this.zzr.post(this.zzp);
    }

    @Override // com.google.android.gms.internal.ads.zzafi
    public final void zzw(final zzagj zzagjVar) {
        this.zzr.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzxt
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zzF(zzagjVar);
            }
        });
    }

    final zzags zzx() {
        return zzU(new zzxx(0, true));
    }

    @Override // com.google.android.gms.internal.ads.zzyj
    public final void zzy(zzv zzvVar) {
        this.zzr.post(this.zzp);
    }

    @Override // com.google.android.gms.internal.ads.zzabg
    public final /* bridge */ /* synthetic */ zzabi zzz(zzabk zzabkVar, long j, long j2, IOException iOException, int i) {
        long jMin;
        zzabi zzabiVarZza;
        zzagj zzagjVar;
        zzxq zzxqVar = (zzxq) zzabkVar;
        zzif zzifVarZzf = zzxqVar.zzf();
        zzwk zzwkVar = new zzwk(zzxqVar.zze(), zzxqVar.zzh(), zzifVarZzf.zzg(), zzifVarZzf.zzh(), j, j2, zzifVarZzf.zzf());
        zzxqVar.zzg();
        String str = zzfk.zza;
        Throwable cause = iOException;
        while (true) {
            if (cause == null) {
                jMin = Math.min((i - 1) * 1000, 5000);
                break;
            }
            if ((cause instanceof zzat) || (cause instanceof FileNotFoundException) || (cause instanceof zzhw) || (cause instanceof zzabn) || ((cause instanceof zzhj) && ((zzhj) cause).zza == 2008)) {
                jMin = -9223372036854775807L;
                break;
            }
            cause = cause.getCause();
        }
        if (jMin == -9223372036854775807L) {
            zzabiVarZza = zzabo.zzb;
        } else {
            int iZzX = zzX();
            boolean z = iZzX > this.zzO;
            if (this.zzK || !((zzagjVar = this.zzC) == null || zzagjVar.zza() == -9223372036854775807L)) {
                this.zzO = iZzX;
            } else {
                boolean z2 = this.zzy;
                if (!z2 || zzT()) {
                    this.zzH = z2;
                    this.zzL = 0L;
                    this.zzO = 0;
                    for (zzyk zzykVar : this.zzv) {
                        zzykVar.zzg(false);
                    }
                    zzxqVar.zzd(0L, 0L);
                } else {
                    this.zzN = true;
                    zzabiVarZza = zzabo.zza;
                }
            }
            zzabiVarZza = zzabo.zza(z, jMin);
        }
        boolean zZza = zzabiVarZza.zza();
        this.zzg.zzg(zzwkVar, new zzwp(1, -1, null, 0, null, zzfk.zzp(zzxqVar.zzg()), zzfk.zzp(this.zzD)), iOException, !zZza);
        if (!zZza) {
            zzxqVar.zze();
        }
        return zzabiVarZza;
    }

    final /* synthetic */ void zzE() {
        if (this.zzQ) {
            return;
        }
        zzwq zzwqVar = this.zzs;
        zzwqVar.getClass();
        zzwqVar.zzs(this);
    }

    final /* synthetic */ void zzF(zzagj zzagjVar) {
        this.zzC = this.zzt == null ? zzagjVar : new zzagi(-9223372036854775807L, 0L);
        this.zzD = zzagjVar.zza();
        boolean z = false;
        if (!this.zzK && zzagjVar.zza() == -9223372036854775807L) {
            z = true;
        }
        this.zzE = z;
        this.zzF = true == z ? 7 : 1;
        if (this.zzy) {
            this.zzi.zzb(this.zzD, zzagjVar, z);
        } else {
            zzD();
        }
    }
}
