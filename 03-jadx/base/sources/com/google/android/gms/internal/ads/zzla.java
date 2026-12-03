package com.google.android.gms.internal.ads;

import android.content.Context;
import android.graphics.SurfaceTexture;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.util.Pair;
import android.view.Surface;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.CopyOnWriteArraySet;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzla extends zzf implements zzjo {
    public static final /* synthetic */ int zzd = 0;
    private final long zzA;
    private final zzdm zzB;
    private final zzfb zzC;
    private final zzkz zzD;
    private final zzjq zzE;
    private final zzjq zzF;
    private int zzG;
    private int zzH;
    private boolean zzI;
    private zzna zzJ;
    private zznb zzK;
    private zzjn zzL;
    private zzax zzM;
    private zzan zzN;
    private Object zzO;
    private Surface zzP;
    private int zzQ;
    private zzet zzR;
    private zzd zzS;
    private float zzT;
    private boolean zzU;
    private boolean zzV;
    private boolean zzW;
    private int zzX;
    private boolean zzY;
    private zzan zzZ;
    private zzml zzaa;
    private int zzab;
    private long zzac;
    private zzyo zzad;
    final zzaat zzb;
    final zzax zzc;
    private final zzdr zze = new zzdr(zzdo.zza);
    private final Context zzf;
    private final zzbb zzg;
    private final zzmt[] zzh;
    private final zzmt[] zzi;
    private final zzaas zzj;
    private final zzdy zzk;
    private final zzll zzl;
    private final zzln zzm;
    private final zzee zzn;
    private final CopyOnWriteArraySet zzo;
    private final zzbd zzp;
    private final List zzq;
    private final boolean zzr;
    private final zznf zzs;
    private final Looper zzt;
    private final zzabb zzu;
    private final zzdo zzv;
    private final zzjw zzw;
    private final zzkv zzx;
    private final zzfq zzy;
    private final zzfr zzz;

    static {
        zzal.zzb("media3.exoplayer");
    }

    public zzla(zzjm zzjmVar, zzbb zzbbVar) {
        try {
            String hexString = Integer.toHexString(System.identityHashCode(this));
            String str = zzfk.zza;
            StringBuilder sb = new StringBuilder(String.valueOf(hexString).length() + 30 + String.valueOf(str).length() + 1);
            sb.append("Init ");
            sb.append(hexString);
            sb.append(" [AndroidXMedia3/1.9.0] [");
            sb.append(str);
            sb.append("]");
            zzef.zzb("ExoPlayerImpl", sb.toString());
            this.zzf = zzjmVar.zza.getApplicationContext();
            this.zzs = (zznf) zzjmVar.zzh.apply(zzjmVar.zzb);
            this.zzX = zzjmVar.zzj;
            this.zzS = zzjmVar.zzk;
            this.zzQ = zzjmVar.zzl;
            this.zzU = false;
            this.zzA = zzjmVar.zzq;
            zzjw zzjwVar = new zzjw(this, null);
            this.zzw = zzjwVar;
            this.zzx = new zzkv(null);
            zzmt[] zzmtVarArrZza = ((zzmy) zzjmVar.zzc.zza()).zza(new Handler(zzjmVar.zzi), zzjwVar, zzjwVar, zzjwVar, zzjwVar);
            this.zzh = zzmtVarArrZza;
            int length = zzmtVarArrZza.length;
            this.zzi = new zzmt[2];
            int i = 0;
            while (true) {
                zzmt[] zzmtVarArr = this.zzi;
                int length2 = zzmtVarArr.length;
                if (i >= 2) {
                    break;
                }
                zzmt zzmtVar = this.zzh[i];
                zzmtVarArr[i] = null;
                i++;
            }
            zzaas zzaasVar = (zzaas) zzjmVar.zze.zza();
            this.zzj = zzaasVar;
            zzabb zzabbVar = (zzabb) zzjmVar.zzg.zza();
            this.zzu = zzabbVar;
            this.zzr = zzjmVar.zzm;
            this.zzK = zzjmVar.zzn;
            this.zzJ = zzjmVar.zzo;
            Looper looper = zzjmVar.zzi;
            this.zzt = looper;
            zzdo zzdoVar = zzjmVar.zzb;
            this.zzv = zzdoVar;
            this.zzg = zzbbVar;
            this.zzn = new zzee(looper, zzdoVar, new zzea() { // from class: com.google.android.gms.internal.ads.zzku
                @Override // com.google.android.gms.internal.ads.zzea
                public final /* synthetic */ void zza(Object obj, zzs zzsVar) {
                    this.zza.zzJ((zzaz) obj, zzsVar);
                }
            });
            CopyOnWriteArraySet copyOnWriteArraySet = new CopyOnWriteArraySet();
            this.zzo = copyOnWriteArraySet;
            this.zzq = new ArrayList();
            this.zzad = new zzyo(0);
            this.zzL = zzjn.zza;
            int length3 = this.zzh.length;
            zzaat zzaatVar = new zzaat(new zzmw[2], new zzaal[2], zzbn.zza, null);
            this.zzb = zzaatVar;
            this.zzp = new zzbd();
            zzaw zzawVar = new zzaw();
            zzawVar.zzc(1, 2, 3, 13, 14, 15, 16, 17, 18, 19, 31, 20, 30, 21, 35, 22, 24, 27, 28, 32);
            zzaasVar.zzd();
            zzawVar.zzb(29, true);
            zzawVar.zzb(23, false);
            zzawVar.zzb(25, false);
            zzawVar.zzb(33, false);
            zzawVar.zzb(26, false);
            zzawVar.zzb(34, false);
            zzax zzaxVarZze = zzawVar.zze();
            this.zzc = zzaxVarZze;
            zzaw zzawVar2 = new zzaw();
            zzawVar2.zzd(zzaxVarZze);
            zzawVar2.zza(4);
            zzawVar2.zza(10);
            this.zzM = zzawVar2.zze();
            this.zzk = zzdoVar.zzd(looper, null);
            zzll zzllVar = new zzll() { // from class: com.google.android.gms.internal.ads.zzjx
                @Override // com.google.android.gms.internal.ads.zzll
                public final /* synthetic */ void zza(zzlk zzlkVar) {
                    this.zza.zzK(zzlkVar);
                }
            };
            this.zzl = zzllVar;
            this.zzaa = zzml.zza(zzaatVar);
            this.zzs.zzx(zzbbVar, looper);
            final zzpy zzpyVar = new zzpy(zzjmVar.zzx);
            zzln zzlnVar = new zzln(this.zzf, this.zzh, this.zzi, zzaasVar, zzaatVar, (zzlr) zzjmVar.zzf.zza(), zzabbVar, 0, false, this.zzs, this.zzK, zzjmVar.zzz, zzjmVar.zzp, false, false, looper, zzdoVar, zzllVar, zzpyVar, null, this.zzL, this.zzx, zzjmVar.zzy);
            this.zzm = zzlnVar;
            Looper looperZzn = zzlnVar.zzn();
            this.zzT = 1.0f;
            zzan zzanVar = zzan.zza;
            this.zzN = zzanVar;
            this.zzZ = zzanVar;
            this.zzab = -1;
            int i2 = zzcz.zza;
            this.zzV = true;
            zze(this.zzs);
            zzabbVar.zzf(new Handler(looper), this.zzs);
            copyOnWriteArraySet.add(this.zzw);
            if (Build.VERSION.SDK_INT >= 31) {
                final Context context = this.zzf;
                final boolean z = zzjmVar.zzv;
                zzdoVar.zzd(zzlnVar.zzn(), null).zzm(new Runnable() { // from class: com.google.android.gms.internal.ads.zzjp
                    @Override // java.lang.Runnable
                    public final /* synthetic */ void run() {
                        zzpu zzpuVarZza = zzpu.zza(context);
                        if (zzpuVarZza == null) {
                            zzef.zzc("ExoPlayerImpl", "MediaMetricsService unavailable.");
                            return;
                        }
                        if (z) {
                            this.zzD(zzpuVarZza);
                        }
                        zzpyVar.zzb(zzpuVarZza.zzb());
                    }
                });
            }
            zzdm zzdmVar = new zzdm(0, looperZzn, looper, zzdoVar, new zzdl() { // from class: com.google.android.gms.internal.ads.zzki
                @Override // com.google.android.gms.internal.ads.zzdl
                public final /* synthetic */ void zza(Object obj, Object obj2) {
                    int iIntValue = ((Integer) obj2).intValue();
                    this.zza.zzL(((Integer) obj).intValue(), iIntValue);
                }
            });
            this.zzB = zzdmVar;
            zzdmVar.zzc(new Runnable() { // from class: com.google.android.gms.internal.ads.zzkn
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzM();
                }
            });
            new zzbz(zzjmVar.zza, looperZzn, zzjmVar.zzi, this.zzw, zzdoVar);
            boolean z2 = (zzjmVar.zzs == Integer.MAX_VALUE || zzjmVar.zzt == Integer.MAX_VALUE) ? false : true;
            zzfq zzfqVar = new zzfq(zzjmVar.zza, looperZzn, zzdoVar);
            this.zzy = zzfqVar;
            zzfqVar.zza(z2);
            this.zzz = new zzfr(zzjmVar.zza, looperZzn, zzdoVar);
            int i3 = zzm.zza;
            zzbv zzbvVar = zzbv.zza;
            this.zzR = zzet.zza;
            this.zzD = Build.VERSION.SDK_INT >= 34 ? new zzkz(this, zzjmVar.zza, null) : null;
            this.zzE = new zzjq(this, 1, null);
            this.zzF = new zzjq(this, 2, null);
            this.zzC = new zzfb(this, this.zzw, zzdoVar, zzjmVar.zzr, zzjmVar.zzs, zzjmVar.zzt, zzjmVar.zzu);
            zzlnVar.zzg(this.zzJ);
            zzlnVar.zzi(this.zzS, false);
            zzau(1, 3, this.zzS);
            zzau(2, 4, Integer.valueOf(this.zzQ));
            zzau(2, 5, 0);
            zzau(1, 9, Boolean.valueOf(this.zzU));
            zzau(6, 8, this.zzx);
            zzau(-1, 16, Integer.valueOf(this.zzX));
        } finally {
            this.zze.zza();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: zzaf, reason: merged with bridge method [inline-methods] */
    public final void zzP(zzjd zzjdVar) {
        zzml zzmlVar = this.zzaa;
        zzml zzmlVarZzh = zzmlVar.zzh(zzmlVar.zzb);
        zzmlVarZzh.zzq = zzmlVarZzh.zzs;
        zzmlVarZzh.zzr = 0L;
        zzml zzmlVarZzam = zzam(zzmlVarZzh, 1);
        if (zzjdVar != null) {
            zzmlVarZzam = zzmlVarZzam.zzf(zzjdVar);
        }
        this.zzG++;
        this.zzm.zzh();
        zzaj(zzmlVarZzam, 0, false, 5, -9223372036854775807L, -1, false);
    }

    private final int zzag(zzml zzmlVar) {
        zzbf zzbfVar = zzmlVar.zza;
        return zzbfVar.zzg() ? this.zzab : zzbfVar.zzo(zzmlVar.zzb.zza, this.zzp).zzc;
    }

    private final long zzah(zzml zzmlVar) {
        zzwt zzwtVar = zzmlVar.zzb;
        if (!zzwtVar.zzb()) {
            return zzfk.zzp(zzai(zzmlVar));
        }
        zzbf zzbfVar = zzmlVar.zza;
        zzbfVar.zzo(zzwtVar.zza, this.zzp);
        long j = zzmlVar.zzc;
        if (j != -9223372036854775807L) {
            return zzfk.zzp(0L) + zzfk.zzp(j);
        }
        long j2 = zzbfVar.zzb(zzag(zzmlVar), this.zza, 0L).zzl;
        return zzfk.zzp(0L);
    }

    private final long zzai(zzml zzmlVar) {
        zzbf zzbfVar = zzmlVar.zza;
        if (zzbfVar.zzg()) {
            return zzfk.zzq(this.zzac);
        }
        boolean z = zzmlVar.zzp;
        long j = zzmlVar.zzs;
        zzwt zzwtVar = zzmlVar.zzb;
        if (zzwtVar.zzb()) {
            return j;
        }
        zzao(zzbfVar, zzwtVar, j);
        return j;
    }

    /* JADX WARN: Code duplicated, block: B:102:0x02a5  */
    /* JADX WARN: Code duplicated, block: B:103:0x02b2  */
    /* JADX WARN: Code duplicated, block: B:105:0x02d4  */
    /* JADX WARN: Code duplicated, block: B:107:0x02da  */
    /* JADX WARN: Code duplicated, block: B:108:0x02e6  */
    /* JADX WARN: Code duplicated, block: B:111:0x02ef  */
    /* JADX WARN: Code duplicated, block: B:113:0x02fb  */
    /* JADX WARN: Code duplicated, block: B:116:0x0309  */
    /* JADX WARN: Code duplicated, block: B:118:0x031d  */
    /* JADX WARN: Code duplicated, block: B:120:0x032d  */
    /* JADX WARN: Code duplicated, block: B:123:0x033d  */
    /* JADX WARN: Code duplicated, block: B:126:0x034b  */
    /* JADX WARN: Code duplicated, block: B:131:0x035e  */
    /* JADX WARN: Code duplicated, block: B:134:0x036f  */
    /* JADX WARN: Code duplicated, block: B:137:0x0384  */
    /* JADX WARN: Code duplicated, block: B:140:0x039a  */
    /* JADX WARN: Code duplicated, block: B:143:0x03bd  */
    /* JADX WARN: Code duplicated, block: B:145:0x03cf  */
    /* JADX WARN: Code duplicated, block: B:146:0x03d1  */
    /* JADX WARN: Code duplicated, block: B:150:0x03de  */
    /* JADX WARN: Code duplicated, block: B:151:0x03e3  */
    /* JADX WARN: Code duplicated, block: B:153:0x03f5  */
    /* JADX WARN: Code duplicated, block: B:154:0x03f8  */
    /* JADX WARN: Code duplicated, block: B:157:0x0404  */
    /* JADX WARN: Code duplicated, block: B:158:0x0406  */
    /* JADX WARN: Code duplicated, block: B:160:0x0416  */
    /* JADX WARN: Code duplicated, block: B:163:0x0421  */
    /* JADX WARN: Code duplicated, block: B:165:0x0435  */
    /* JADX WARN: Code duplicated, block: B:166:0x0437  */
    /* JADX WARN: Code duplicated, block: B:170:0x0446  */
    /* JADX WARN: Code duplicated, block: B:173:0x0456  */
    /* JADX WARN: Code duplicated, block: B:176:0x046e A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:178:0x0472  */
    /* JADX WARN: Code duplicated, block: B:181:0x0478 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:183:0x047c  */
    /* JADX WARN: Code duplicated, block: B:186:0x0482 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:191:0x048d  */
    /* JADX WARN: Code duplicated, block: B:194:0x0494 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:196:0x0498  */
    /* JADX WARN: Code duplicated, block: B:199:0x04a0 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:204:0x04aa  */
    /* JADX WARN: Code duplicated, block: B:207:0x04b7 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:209:0x04bd  */
    /* JADX WARN: Code duplicated, block: B:212:0x04c5 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:214:0x04cb  */
    /* JADX WARN: Code duplicated, block: B:217:0x04df  */
    /* JADX WARN: Code duplicated, block: B:39:0x00ea  */
    /* JADX WARN: Code duplicated, block: B:41:0x00f0  */
    /* JADX WARN: Code duplicated, block: B:42:0x0107  */
    /* JADX WARN: Code duplicated, block: B:44:0x010d  */
    /* JADX WARN: Code duplicated, block: B:48:0x011a  */
    /* JADX WARN: Code duplicated, block: B:51:0x012a  */
    /* JADX WARN: Code duplicated, block: B:54:0x0138 A[LOOP:1: B:52:0x0132->B:54:0x0138, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:59:0x0155  */
    /* JADX WARN: Code duplicated, block: B:60:0x0158  */
    /* JADX WARN: Code duplicated, block: B:63:0x0183  */
    /* JADX WARN: Code duplicated, block: B:64:0x0185  */
    /* JADX WARN: Code duplicated, block: B:67:0x018d  */
    /* JADX WARN: Code duplicated, block: B:68:0x018f  */
    /* JADX WARN: Code duplicated, block: B:71:0x0195  */
    /* JADX WARN: Code duplicated, block: B:74:0x019e  */
    /* JADX WARN: Code duplicated, block: B:75:0x01a0  */
    /* JADX WARN: Code duplicated, block: B:77:0x01a4  */
    /* JADX WARN: Code duplicated, block: B:79:0x01b4  */
    /* JADX WARN: Code duplicated, block: B:81:0x01bf  */
    /* JADX WARN: Code duplicated, block: B:82:0x01e9  */
    /* JADX WARN: Code duplicated, block: B:84:0x01f9  */
    /* JADX WARN: Code duplicated, block: B:86:0x0201  */
    /* JADX WARN: Code duplicated, block: B:87:0x020e  */
    /* JADX WARN: Code duplicated, block: B:89:0x0213  */
    /* JADX WARN: Code duplicated, block: B:90:0x021a  */
    /* JADX WARN: Code duplicated, block: B:91:0x021d  */
    /* JADX WARN: Code duplicated, block: B:93:0x0225  */
    /* JADX WARN: Code duplicated, block: B:94:0x022c  */
    /* JADX WARN: Code duplicated, block: B:98:0x025c  */
    /* JADX WARN: Code duplicated, block: B:99:0x028d  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r15v15 */
    /* JADX WARN: Type inference failed for: r15v4 */
    /* JADX WARN: Type inference failed for: r15v5, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r15v9 */
    /* JADX WARN: Type inference failed for: r5v10 */
    /* JADX WARN: Type inference failed for: r5v6, types: [com.google.android.gms.internal.ads.zzbf] */
    /* JADX WARN: Type inference failed for: r5v8 */
    /* JADX WARN: Type inference failed for: r5v9 */
    private final void zzaj(final zzml zzmlVar, final int i, boolean z, int i2, long j, int i3, boolean z2) {
        int i4;
        zzml zzmlVar2;
        zzbf zzbfVar;
        final int i5;
        boolean z3;
        Pair pair;
        boolean z4;
        boolean z5;
        int i6;
        boolean zBooleanValue;
        final int iIntValue;
        final zzak zzakVar;
        zzam zzamVarZza;
        List list;
        int i7;
        zzap zzapVar;
        int i8;
        zzbf zzbfVarZzq;
        zzan zzanVarZzw;
        boolean zEquals;
        int i9;
        int i10;
        int i11;
        zzjd zzjdVar;
        zzjd zzjdVar2;
        zzaat zzaatVar;
        zzaat zzaatVar2;
        zzax zzaxVar;
        zzbb zzbbVar;
        zzf zzfVar;
        zzbf zzbfVarZzq2;
        zzax zzaxVar2;
        boolean z6;
        zzbf zzbfVarZzq3;
        ?? r15;
        int iZzi;
        int i12;
        boolean z7;
        ?? Zzq;
        int iZzs;
        ?? r5;
        zzbf zzbfVarZzq4;
        zzbb zzbbVar2;
        long j2;
        zzbf zzbfVarZzq5;
        boolean z8;
        boolean zZzg;
        boolean z9;
        boolean z10;
        int i13;
        boolean z11;
        boolean z12;
        boolean z13;
        int i14;
        boolean z14;
        int i15;
        boolean z15;
        zzax zzaxVarZze;
        zzee zzeeVar;
        zzbd zzbdVar;
        int i16;
        int i17;
        Object obj;
        zzak zzakVar2;
        Object obj2;
        long jZzak;
        long jZzak2;
        int iZzs2;
        int iZzr;
        int i18;
        Object obj3;
        zzak zzakVar3;
        Object obj4;
        long jZzp;
        long jZzp2;
        zzwt zzwtVar;
        int i19 = i2;
        zzml zzmlVar3 = this.zzaa;
        this.zzaa = zzmlVar;
        zzbf zzbfVar2 = zzmlVar3.zza;
        zzbf zzbfVar3 = zzmlVar.zza;
        boolean zEquals2 = zzbfVar2.equals(zzbfVar3);
        if (!zzbfVar3.zzg() || !zzbfVar2.zzg()) {
            if (zzbfVar3.zzg() != zzbfVar2.zzg()) {
                pair = new Pair(true, 3);
            } else {
                zzwt zzwtVar2 = zzmlVar3.zzb;
                Object obj5 = zzwtVar2.zza;
                i4 = 0;
                zzbd zzbdVar2 = this.zzp;
                int i20 = zzbfVar2.zzo(obj5, zzbdVar2).zzc;
                zzbe zzbeVar = this.zza;
                Object obj6 = zzbfVar2.zzb(i20, zzbeVar, 0L).zzb;
                zzwt zzwtVar3 = zzmlVar.zzb;
                zzmlVar2 = zzmlVar3;
                zzbfVar = zzbfVar2;
                if (obj6.equals(zzbfVar3.zzb(zzbfVar3.zzo(zzwtVar3.zza, zzbdVar2).zzc, zzbeVar, 0L).zzb)) {
                    if (z) {
                        if (i19 != 0) {
                            i5 = i19;
                        } else if (zzwtVar2.zzd < zzwtVar3.zzd) {
                            pair = new Pair(true, 0);
                            i5 = 0;
                            z3 = true;
                        } else {
                            i5 = 0;
                        }
                        z3 = true;
                    } else {
                        i5 = i19;
                        z3 = false;
                    }
                    pair = new Pair(false, -1);
                } else {
                    if (z) {
                        if (i19 == 0) {
                            i19 = 0;
                            i6 = 1;
                            z5 = true;
                        } else {
                            z4 = true;
                            z5 = true;
                        }
                        pair = new Pair(true, Integer.valueOf(i6));
                        i5 = i19;
                        z3 = z5;
                    } else {
                        z4 = false;
                        z5 = false;
                    }
                    if (z4 && i19 == 1) {
                        i6 = 2;
                    } else {
                        if (zEquals2) {
                            throw new IllegalStateException();
                        }
                        i6 = 3;
                    }
                    pair = new Pair(true, Integer.valueOf(i6));
                    i5 = i19;
                    z3 = z5;
                }
            }
            zBooleanValue = ((Boolean) pair.first).booleanValue();
            iIntValue = ((Integer) pair.second).intValue();
            if (zBooleanValue) {
                if (zzbfVar3.zzg()) {
                    zzakVar = null;
                } else {
                    zzakVar = zzbfVar3.zzb(zzbfVar3.zzo(zzmlVar.zzb.zza, this.zzp).zzc, this.zza, 0L).zzd;
                }
                this.zzZ = zzan.zza;
            } else {
                zzakVar = null;
            }
            if (zBooleanValue || !zzmlVar2.zzj.equals(zzmlVar.zzj)) {
                zzamVarZza = this.zzZ.zza();
                list = zzmlVar.zzj;
                for (i7 = i4; i7 < list.size(); i7++) {
                    zzapVar = (zzap) list.get(i7);
                    for (i8 = i4; i8 < zzapVar.zza(); i8++) {
                        zzapVar.zzb(i8).zza(zzamVarZza);
                    }
                }
                this.zzZ = zzamVarZza.zzw();
            }
            zzbfVarZzq = zzq();
            if (zzbfVarZzq.zzg()) {
                zzanVarZzw = this.zzZ;
            } else {
                zzak zzakVar4 = zzbfVarZzq.zzb(zzs(), this.zza, 0L).zzd;
                zzam zzamVarZza2 = this.zzZ.zza();
                zzamVarZza2.zzv(zzakVar4.zzd);
                zzanVarZzw = zzamVarZza2.zzw();
            }
            zEquals = zzanVarZzw.equals(this.zzN);
            this.zzN = zzanVarZzw;
            if (zzmlVar2.zzl != zzmlVar.zzl) {
                i9 = 1;
            } else {
                i9 = i4;
            }
            if (zzmlVar2.zze != zzmlVar.zze) {
                i10 = 1;
            } else {
                i10 = i4;
            }
            if (i10 == 0 || i9 != 0) {
                zzas();
            }
            if (zzmlVar2.zzg != zzmlVar.zzg) {
                i11 = 1;
            } else {
                i11 = i4;
            }
            if (!zEquals2) {
                this.zzn.zzd(i4, new zzdz() { // from class: com.google.android.gms.internal.ads.zzkq
                    @Override // com.google.android.gms.internal.ads.zzdz
                    public final /* synthetic */ void zza(Object obj7) {
                        int i21 = zzla.zzd;
                        ((zzaz) obj7).zzb(zzmlVar.zza, i);
                    }
                });
            }
            if (z3) {
                zzbdVar = new zzbd();
                if (zzbfVar.zzg()) {
                    i16 = i3;
                    i17 = i16;
                    obj = null;
                    zzakVar2 = null;
                    obj2 = null;
                } else {
                    Object obj7 = zzmlVar2.zzb.zza;
                    zzbf zzbfVar4 = zzbfVar;
                    zzbfVar4.zzo(obj7, zzbdVar);
                    int i21 = zzbdVar.zzc;
                    int iZze = zzbfVar4.zze(obj7);
                    zzbe zzbeVar2 = this.zza;
                    Object obj8 = zzbfVar4.zzb(i21, zzbeVar2, 0L).zzb;
                    zzakVar2 = zzbeVar2.zzd;
                    i16 = i21;
                    obj = obj8;
                    obj2 = obj7;
                    i17 = iZze;
                }
                if (i5 == 0) {
                    zzwtVar = zzmlVar2.zzb;
                    if (zzwtVar.zzb()) {
                        jZzak = zzbdVar.zzh(zzwtVar.zzb, zzwtVar.zzc);
                        jZzak2 = zzak(zzmlVar2);
                    } else {
                        if (zzwtVar.zze != -1) {
                            jZzak = zzak(this.zzaa);
                        } else {
                            jZzak = zzbdVar.zzd;
                        }
                        jZzak2 = jZzak;
                    }
                } else if (zzmlVar2.zzb.zzb()) {
                    jZzak = zzmlVar2.zzs;
                    jZzak2 = zzak(zzmlVar2);
                } else {
                    jZzak = zzmlVar2.zzs;
                    jZzak2 = jZzak;
                }
                String str = zzfk.zza;
                zzwt zzwtVar4 = zzmlVar2.zzb;
                final zzba zzbaVar = new zzba(obj, i16, zzakVar2, obj2, i17, zzfk.zzp(jZzak), zzfk.zzp(jZzak2), zzwtVar4.zzb, zzwtVar4.zzc);
                iZzs2 = zzs();
                iZzr = zzr();
                if (this.zzaa.zza.zzg()) {
                    i18 = iZzr;
                    obj3 = null;
                    zzakVar3 = null;
                    obj4 = null;
                } else {
                    zzml zzmlVar4 = this.zzaa;
                    Object obj9 = zzmlVar4.zzb.zza;
                    zzmlVar4.zza.zzo(obj9, this.zzp);
                    int iZze2 = this.zzaa.zza.zze(obj9);
                    zzbf zzbfVar5 = this.zzaa.zza;
                    zzbe zzbeVar3 = this.zza;
                    i18 = iZze2;
                    obj3 = zzbfVar5.zzb(iZzs2, zzbeVar3, 0L).zzb;
                    zzakVar3 = zzbeVar3.zzd;
                    obj4 = obj9;
                }
                jZzp = zzfk.zzp(j);
                if (this.zzaa.zzb.zzb()) {
                    jZzp2 = zzfk.zzp(zzak(this.zzaa));
                } else {
                    jZzp2 = jZzp;
                }
                zzwt zzwtVar5 = this.zzaa.zzb;
                final zzba zzbaVar2 = new zzba(obj3, iZzs2, zzakVar3, obj4, i18, jZzp, jZzp2, zzwtVar5.zzb, zzwtVar5.zzc);
                this.zzn.zzd(11, new zzdz() { // from class: com.google.android.gms.internal.ads.zzkr
                    @Override // com.google.android.gms.internal.ads.zzdz
                    public final /* synthetic */ void zza(Object obj10) {
                        int i22 = zzla.zzd;
                        ((zzaz) obj10).zzo(zzbaVar, zzbaVar2, i5);
                    }
                });
            } else {
                i9 = i9;
                zEquals = zEquals;
            }
            if (zBooleanValue) {
                this.zzn.zzd(1, new zzdz() { // from class: com.google.android.gms.internal.ads.zzks
                    @Override // com.google.android.gms.internal.ads.zzdz
                    public final /* synthetic */ void zza(Object obj10) {
                        int i22 = zzla.zzd;
                        ((zzaz) obj10).zzc(zzakVar, iIntValue);
                    }
                });
            }
            zzjdVar = zzmlVar2.zzf;
            zzjdVar2 = zzmlVar.zzf;
            if (zzjdVar != zzjdVar2) {
                zzeeVar = this.zzn;
                zzeeVar.zzd(10, new zzdz() { // from class: com.google.android.gms.internal.ads.zzkt
                    @Override // com.google.android.gms.internal.ads.zzdz
                    public final /* synthetic */ void zza(Object obj10) {
                        int i22 = zzla.zzd;
                        ((zzaz) obj10).zzn(zzmlVar.zzf);
                    }
                });
                if (zzjdVar2 != null) {
                    zzeeVar.zzd(10, new zzdz() { // from class: com.google.android.gms.internal.ads.zzjy
                        @Override // com.google.android.gms.internal.ads.zzdz
                        public final /* synthetic */ void zza(Object obj10) {
                            int i22 = zzla.zzd;
                            ((zzaz) obj10).zzm(zzmlVar.zzf);
                        }
                    });
                }
            }
            zzaatVar = zzmlVar2.zzi;
            zzaatVar2 = zzmlVar.zzi;
            if (zzaatVar != zzaatVar2) {
                this.zzj.zzp(zzaatVar2.zze);
                this.zzn.zzd(2, new zzdz() { // from class: com.google.android.gms.internal.ads.zzjz
                    @Override // com.google.android.gms.internal.ads.zzdz
                    public final /* synthetic */ void zza(Object obj10) {
                        int i22 = zzla.zzd;
                        ((zzaz) obj10).zzd(zzmlVar.zzi.zzd);
                    }
                });
            }
            if (!zEquals) {
                final zzan zzanVar = this.zzN;
                this.zzn.zzd(14, new zzdz() { // from class: com.google.android.gms.internal.ads.zzka
                    @Override // com.google.android.gms.internal.ads.zzdz
                    public final /* synthetic */ void zza(Object obj10) {
                        int i22 = zzla.zzd;
                        ((zzaz) obj10).zze(zzanVar);
                    }
                });
            }
            if (i11 != 0) {
                this.zzn.zzd(3, new zzdz() { // from class: com.google.android.gms.internal.ads.zzkb
                    @Override // com.google.android.gms.internal.ads.zzdz
                    public final /* synthetic */ void zza(Object obj10) {
                        int i22 = zzla.zzd;
                        ((zzaz) obj10).zzf(zzmlVar.zzg);
                    }
                });
            }
            if (i10 == 0 || i9 != 0) {
                this.zzn.zzd(-1, new zzdz() { // from class: com.google.android.gms.internal.ads.zzkc
                    @Override // com.google.android.gms.internal.ads.zzdz
                    public final /* synthetic */ void zza(Object obj10) {
                        int i22 = zzla.zzd;
                        zzml zzmlVar5 = zzmlVar;
                        ((zzaz) obj10).zzh(zzmlVar5.zzl, zzmlVar5.zze);
                    }
                });
            }
            if (i10 != 0) {
                this.zzn.zzd(4, new zzdz() { // from class: com.google.android.gms.internal.ads.zzkd
                    @Override // com.google.android.gms.internal.ads.zzdz
                    public final /* synthetic */ void zza(Object obj10) {
                        int i22 = zzla.zzd;
                        ((zzaz) obj10).zzi(zzmlVar.zze);
                    }
                });
            }
            if (i9 == 0 || zzmlVar2.zzm != zzmlVar.zzm) {
                this.zzn.zzd(5, new zzdz() { // from class: com.google.android.gms.internal.ads.zzke
                    @Override // com.google.android.gms.internal.ads.zzdz
                    public final /* synthetic */ void zza(Object obj10) {
                        int i22 = zzla.zzd;
                        zzml zzmlVar5 = zzmlVar;
                        ((zzaz) obj10).zzj(zzmlVar5.zzl, zzmlVar5.zzm);
                    }
                });
            }
            if (zzmlVar2.zzn != zzmlVar.zzn) {
                this.zzn.zzd(6, new zzdz() { // from class: com.google.android.gms.internal.ads.zzkf
                    @Override // com.google.android.gms.internal.ads.zzdz
                    public final /* synthetic */ void zza(Object obj10) {
                        int i22 = zzla.zzd;
                        ((zzaz) obj10).zzk(zzmlVar.zzn);
                    }
                });
            }
            if (zzmlVar2.zzj() != zzmlVar.zzj()) {
                this.zzn.zzd(7, new zzdz() { // from class: com.google.android.gms.internal.ads.zzkg
                    @Override // com.google.android.gms.internal.ads.zzdz
                    public final /* synthetic */ void zza(Object obj10) {
                        int i22 = zzla.zzd;
                        ((zzaz) obj10).zzl(zzmlVar.zzj());
                    }
                });
            }
            if (!zzmlVar2.zzo.equals(zzmlVar.zzo)) {
                this.zzn.zzd(12, new zzdz() { // from class: com.google.android.gms.internal.ads.zzkh
                    @Override // com.google.android.gms.internal.ads.zzdz
                    public final /* synthetic */ void zza(Object obj10) {
                        int i22 = zzla.zzd;
                        ((zzaz) obj10).zzp(zzmlVar.zzo);
                    }
                });
            }
            zzaxVar = this.zzM;
            zzbbVar = this.zzg;
            zzax zzaxVar3 = this.zzc;
            String str2 = zzfk.zza;
            boolean zZzx = zzbbVar.zzx();
            zzfVar = (zzf) zzbbVar;
            zzbfVarZzq2 = zzfVar.zzq();
            if (!zzbfVarZzq2.zzg()) {
                zzaxVar2 = zzaxVar;
                z6 = zzbfVarZzq2.zzb(zzfVar.zzs(), zzfVar.zza, 0L).zzh;
                zzbfVarZzq3 = zzfVar.zzq();
                if (zzbfVarZzq3.zzg()) {
                    i12 = -1;
                    r15 = 0;
                    z7 = false;
                } else {
                    int iZzs3 = zzfVar.zzs();
                    zzfVar.zzl();
                    zzfVar.zzm();
                    r15 = 0;
                    r15 = 0;
                    iZzi = zzbfVarZzq3.zzi(iZzs3, 0, false);
                    i12 = -1;
                    if (iZzi != -1) {
                        z7 = true;
                    } else {
                        z7 = false;
                    }
                }
                Zzq = zzfVar.zzq();
                if (Zzq.zzg()) {
                    r5 = r15;
                } else {
                    iZzs = zzfVar.zzs();
                    zzfVar.zzl();
                    zzfVar.zzm();
                    if (Zzq.zzh(iZzs, r15, r15) != i12) {
                        r5 = 1;
                    } else {
                        r5 = r15;
                    }
                }
                zzbfVarZzq4 = zzfVar.zzq();
                if (!zzbfVarZzq4.zzg()) {
                    zzbbVar2 = zzbbVar;
                    j2 = 0;
                    boolean z16 = zzbfVarZzq4.zzb(zzfVar.zzs(), zzfVar.zza, 0L).zzb();
                    zzbfVarZzq5 = zzfVar.zzq();
                    if (zzbfVarZzq5.zzg() && zzbfVarZzq5.zzb(zzfVar.zzs(), zzfVar.zza, j2).zzi) {
                        z8 = true;
                    } else {
                        z8 = false;
                    }
                    zZzg = zzbbVar2.zzq().zzg();
                    zzaw zzawVar = new zzaw();
                    zzawVar.zzd(zzaxVar3);
                    boolean z17 = !zZzx;
                    zzawVar.zzb(4, z17);
                    if (z6 || zZzx) {
                        z9 = false;
                    } else {
                        z9 = true;
                    }
                    zzawVar.zzb(5, z9);
                    if (z7 || zZzx) {
                        z10 = false;
                    } else {
                        z10 = true;
                    }
                    zzawVar.zzb(6, z10);
                    if (!zZzg || (!(z7 || !z16 || z6) || zZzx)) {
                        i13 = 7;
                        z11 = false;
                    } else {
                        i13 = 7;
                        z11 = true;
                    }
                    zzawVar.zzb(i13, z11);
                    if (r5 != 0 || zZzx) {
                        z12 = false;
                    } else {
                        z12 = true;
                    }
                    zzawVar.zzb(8, z12);
                    if (!zZzg || ((r5 == 0 && !(z16 && z8)) || zZzx)) {
                        z13 = false;
                    } else {
                        z13 = true;
                    }
                    zzawVar.zzb(9, z13);
                    zzawVar.zzb(10, z17);
                    if (z6 || zZzx) {
                        i14 = 11;
                        z14 = false;
                    } else {
                        i14 = 11;
                        z14 = true;
                    }
                    zzawVar.zzb(i14, z14);
                    if (z6 || zZzx) {
                        i15 = 12;
                        z15 = false;
                    } else {
                        i15 = 12;
                        z15 = true;
                    }
                    zzawVar.zzb(i15, z15);
                    zzaxVarZze = zzawVar.zze();
                    this.zzM = zzaxVarZze;
                    if (!zzaxVarZze.equals(zzaxVar2)) {
                        this.zzn.zzd(13, new zzdz() { // from class: com.google.android.gms.internal.ads.zzkj
                            @Override // com.google.android.gms.internal.ads.zzdz
                            public final /* synthetic */ void zza(Object obj10) {
                                this.zza.zzN((zzaz) obj10);
                            }
                        });
                    }
                    this.zzn.zze();
                    boolean z18 = zzmlVar2.zzp;
                    boolean z19 = zzmlVar.zzp;
                }
                zzbbVar2 = zzbbVar;
                j2 = 0;
                zzbfVarZzq5 = zzfVar.zzq();
                if (zzbfVarZzq5.zzg()) {
                    z8 = false;
                } else {
                    z8 = false;
                }
                zZzg = zzbbVar2.zzq().zzg();
                zzaw zzawVar2 = new zzaw();
                zzawVar2.zzd(zzaxVar3);
                boolean z110 = !zZzx;
                zzawVar2.zzb(4, z110);
                if (z6) {
                    z9 = false;
                } else {
                    z9 = false;
                }
                zzawVar2.zzb(5, z9);
                if (z7) {
                    z10 = false;
                } else {
                    z10 = false;
                }
                zzawVar2.zzb(6, z10);
                if (zZzg) {
                    i13 = 7;
                    z11 = false;
                } else {
                    i13 = 7;
                    z11 = false;
                }
                zzawVar2.zzb(i13, z11);
                if (r5 != 0) {
                    z12 = false;
                } else {
                    z12 = false;
                }
                zzawVar2.zzb(8, z12);
                if (zZzg) {
                    z13 = false;
                } else {
                    z13 = false;
                }
                zzawVar2.zzb(9, z13);
                zzawVar2.zzb(10, z110);
                if (z6) {
                    i14 = 11;
                    z14 = false;
                } else {
                    i14 = 11;
                    z14 = false;
                }
                zzawVar2.zzb(i14, z14);
                if (z6) {
                    i15 = 12;
                    z15 = false;
                } else {
                    i15 = 12;
                    z15 = false;
                }
                zzawVar2.zzb(i15, z15);
                zzaxVarZze = zzawVar2.zze();
                this.zzM = zzaxVarZze;
                if (!zzaxVarZze.equals(zzaxVar2)) {
                    this.zzn.zzd(13, new zzdz() { // from class: com.google.android.gms.internal.ads.zzkj
                        @Override // com.google.android.gms.internal.ads.zzdz
                        public final /* synthetic */ void zza(Object obj10) {
                            this.zza.zzN((zzaz) obj10);
                        }
                    });
                }
                this.zzn.zze();
                boolean z111 = zzmlVar2.zzp;
                boolean z112 = zzmlVar.zzp;
            }
            zzaxVar2 = zzaxVar;
            zzbfVarZzq3 = zzfVar.zzq();
            if (zzbfVarZzq3.zzg()) {
                i12 = -1;
                r15 = 0;
                z7 = false;
            } else {
                int iZzs4 = zzfVar.zzs();
                zzfVar.zzl();
                zzfVar.zzm();
                r15 = 0;
                r15 = 0;
                iZzi = zzbfVarZzq3.zzi(iZzs4, 0, false);
                i12 = -1;
                if (iZzi != -1) {
                    z7 = true;
                } else {
                    z7 = false;
                }
            }
            Zzq = zzfVar.zzq();
            if (Zzq.zzg()) {
                r5 = r15;
            } else {
                iZzs = zzfVar.zzs();
                zzfVar.zzl();
                zzfVar.zzm();
                if (Zzq.zzh(iZzs, r15, r15) != i12) {
                    r5 = 1;
                } else {
                    r5 = r15;
                }
            }
            zzbfVarZzq4 = zzfVar.zzq();
            if (!zzbfVarZzq4.zzg()) {
                zzbbVar2 = zzbbVar;
                j2 = 0;
                if (zzbfVarZzq4.zzb(zzfVar.zzs(), zzfVar.zza, 0L).zzb()) {
                }
                zzbfVarZzq5 = zzfVar.zzq();
                if (zzbfVarZzq5.zzg()) {
                    z8 = false;
                } else {
                    z8 = false;
                }
                zZzg = zzbbVar2.zzq().zzg();
                zzaw zzawVar3 = new zzaw();
                zzawVar3.zzd(zzaxVar3);
                boolean z113 = !zZzx;
                zzawVar3.zzb(4, z113);
                if (z6) {
                    z9 = false;
                } else {
                    z9 = false;
                }
                zzawVar3.zzb(5, z9);
                if (z7) {
                    z10 = false;
                } else {
                    z10 = false;
                }
                zzawVar3.zzb(6, z10);
                if (zZzg) {
                    i13 = 7;
                    z11 = false;
                } else {
                    i13 = 7;
                    z11 = false;
                }
                zzawVar3.zzb(i13, z11);
                if (r5 != 0) {
                    z12 = false;
                } else {
                    z12 = false;
                }
                zzawVar3.zzb(8, z12);
                if (zZzg) {
                    z13 = false;
                } else {
                    z13 = false;
                }
                zzawVar3.zzb(9, z13);
                zzawVar3.zzb(10, z113);
                if (z6) {
                    i14 = 11;
                    z14 = false;
                } else {
                    i14 = 11;
                    z14 = false;
                }
                zzawVar3.zzb(i14, z14);
                if (z6) {
                    i15 = 12;
                    z15 = false;
                } else {
                    i15 = 12;
                    z15 = false;
                }
                zzawVar3.zzb(i15, z15);
                zzaxVarZze = zzawVar3.zze();
                this.zzM = zzaxVarZze;
                if (!zzaxVarZze.equals(zzaxVar2)) {
                    this.zzn.zzd(13, new zzdz() { // from class: com.google.android.gms.internal.ads.zzkj
                        @Override // com.google.android.gms.internal.ads.zzdz
                        public final /* synthetic */ void zza(Object obj10) {
                            this.zza.zzN((zzaz) obj10);
                        }
                    });
                }
                this.zzn.zze();
                boolean z114 = zzmlVar2.zzp;
                boolean z115 = zzmlVar.zzp;
            }
            zzbbVar2 = zzbbVar;
            j2 = 0;
            zzbfVarZzq5 = zzfVar.zzq();
            if (zzbfVarZzq5.zzg()) {
                z8 = false;
            } else {
                z8 = false;
            }
            zZzg = zzbbVar2.zzq().zzg();
            zzaw zzawVar4 = new zzaw();
            zzawVar4.zzd(zzaxVar3);
            boolean z116 = !zZzx;
            zzawVar4.zzb(4, z116);
            if (z6) {
                z9 = false;
            } else {
                z9 = false;
            }
            zzawVar4.zzb(5, z9);
            if (z7) {
                z10 = false;
            } else {
                z10 = false;
            }
            zzawVar4.zzb(6, z10);
            if (zZzg) {
                i13 = 7;
                z11 = false;
            } else {
                i13 = 7;
                z11 = false;
            }
            zzawVar4.zzb(i13, z11);
            if (r5 != 0) {
                z12 = false;
            } else {
                z12 = false;
            }
            zzawVar4.zzb(8, z12);
            if (zZzg) {
                z13 = false;
            } else {
                z13 = false;
            }
            zzawVar4.zzb(9, z13);
            zzawVar4.zzb(10, z116);
            if (z6) {
                i14 = 11;
                z14 = false;
            } else {
                i14 = 11;
                z14 = false;
            }
            zzawVar4.zzb(i14, z14);
            if (z6) {
                i15 = 12;
                z15 = false;
            } else {
                i15 = 12;
                z15 = false;
            }
            zzawVar4.zzb(i15, z15);
            zzaxVarZze = zzawVar4.zze();
            this.zzM = zzaxVarZze;
            if (!zzaxVarZze.equals(zzaxVar2)) {
                this.zzn.zzd(13, new zzdz() { // from class: com.google.android.gms.internal.ads.zzkj
                    @Override // com.google.android.gms.internal.ads.zzdz
                    public final /* synthetic */ void zza(Object obj10) {
                        this.zza.zzN((zzaz) obj10);
                    }
                });
            }
            this.zzn.zze();
            boolean z117 = zzmlVar2.zzp;
            boolean z118 = zzmlVar.zzp;
        }
        pair = new Pair(false, -1);
        zzmlVar2 = zzmlVar3;
        zzbfVar = zzbfVar2;
        i4 = 0;
        i5 = i19;
        z3 = z;
        zBooleanValue = ((Boolean) pair.first).booleanValue();
        iIntValue = ((Integer) pair.second).intValue();
        if (zBooleanValue) {
            if (zzbfVar3.zzg()) {
                zzakVar = zzbfVar3.zzb(zzbfVar3.zzo(zzmlVar.zzb.zza, this.zzp).zzc, this.zza, 0L).zzd;
            } else {
                zzakVar = null;
            }
            this.zzZ = zzan.zza;
        } else {
            zzakVar = null;
        }
        if (zBooleanValue) {
            zzamVarZza = this.zzZ.zza();
            list = zzmlVar.zzj;
            while (i7 < list.size()) {
                zzapVar = (zzap) list.get(i7);
                while (i8 < zzapVar.zza()) {
                    zzapVar.zzb(i8).zza(zzamVarZza);
                }
            }
            this.zzZ = zzamVarZza.zzw();
        } else {
            zzamVarZza = this.zzZ.zza();
            list = zzmlVar.zzj;
            while (i7 < list.size()) {
                zzapVar = (zzap) list.get(i7);
                while (i8 < zzapVar.zza()) {
                    zzapVar.zzb(i8).zza(zzamVarZza);
                }
            }
            this.zzZ = zzamVarZza.zzw();
        }
        zzbfVarZzq = zzq();
        if (zzbfVarZzq.zzg()) {
            zzanVarZzw = this.zzZ;
        } else {
            zzak zzakVar5 = zzbfVarZzq.zzb(zzs(), this.zza, 0L).zzd;
            zzam zzamVarZza3 = this.zzZ.zza();
            zzamVarZza3.zzv(zzakVar5.zzd);
            zzanVarZzw = zzamVarZza3.zzw();
        }
        zEquals = zzanVarZzw.equals(this.zzN);
        this.zzN = zzanVarZzw;
        if (zzmlVar2.zzl != zzmlVar.zzl) {
            i9 = 1;
        } else {
            i9 = i4;
        }
        if (zzmlVar2.zze != zzmlVar.zze) {
            i10 = 1;
        } else {
            i10 = i4;
        }
        if (i10 == 0) {
            zzas();
        } else {
            zzas();
        }
        if (zzmlVar2.zzg != zzmlVar.zzg) {
            i11 = 1;
        } else {
            i11 = i4;
        }
        if (!zEquals2) {
            this.zzn.zzd(i4, new zzdz() { // from class: com.google.android.gms.internal.ads.zzkq
                @Override // com.google.android.gms.internal.ads.zzdz
                public final /* synthetic */ void zza(Object obj10) {
                    int i22 = zzla.zzd;
                    ((zzaz) obj10).zzb(zzmlVar.zza, i);
                }
            });
        }
        if (z3) {
            zzbdVar = new zzbd();
            if (zzbfVar.zzg()) {
                Object obj10 = zzmlVar2.zzb.zza;
                zzbf zzbfVar6 = zzbfVar;
                zzbfVar6.zzo(obj10, zzbdVar);
                int i22 = zzbdVar.zzc;
                int iZze3 = zzbfVar6.zze(obj10);
                zzbe zzbeVar4 = this.zza;
                Object obj11 = zzbfVar6.zzb(i22, zzbeVar4, 0L).zzb;
                zzakVar2 = zzbeVar4.zzd;
                i16 = i22;
                obj = obj11;
                obj2 = obj10;
                i17 = iZze3;
            } else {
                i16 = i3;
                i17 = i16;
                obj = null;
                zzakVar2 = null;
                obj2 = null;
            }
            if (i5 == 0) {
                zzwtVar = zzmlVar2.zzb;
                if (zzwtVar.zzb()) {
                    jZzak = zzbdVar.zzh(zzwtVar.zzb, zzwtVar.zzc);
                    jZzak2 = zzak(zzmlVar2);
                } else {
                    if (zzwtVar.zze != -1) {
                        jZzak = zzak(this.zzaa);
                    } else {
                        jZzak = zzbdVar.zzd;
                    }
                    jZzak2 = jZzak;
                }
            } else if (zzmlVar2.zzb.zzb()) {
                jZzak = zzmlVar2.zzs;
                jZzak2 = zzak(zzmlVar2);
            } else {
                jZzak = zzmlVar2.zzs;
                jZzak2 = jZzak;
            }
            String str3 = zzfk.zza;
            zzwt zzwtVar6 = zzmlVar2.zzb;
            final zzba zzbaVar3 = new zzba(obj, i16, zzakVar2, obj2, i17, zzfk.zzp(jZzak), zzfk.zzp(jZzak2), zzwtVar6.zzb, zzwtVar6.zzc);
            iZzs2 = zzs();
            iZzr = zzr();
            if (this.zzaa.zza.zzg()) {
                zzml zzmlVar5 = this.zzaa;
                Object obj12 = zzmlVar5.zzb.zza;
                zzmlVar5.zza.zzo(obj12, this.zzp);
                int iZze4 = this.zzaa.zza.zze(obj12);
                zzbf zzbfVar7 = this.zzaa.zza;
                zzbe zzbeVar5 = this.zza;
                i18 = iZze4;
                obj3 = zzbfVar7.zzb(iZzs2, zzbeVar5, 0L).zzb;
                zzakVar3 = zzbeVar5.zzd;
                obj4 = obj12;
            } else {
                i18 = iZzr;
                obj3 = null;
                zzakVar3 = null;
                obj4 = null;
            }
            jZzp = zzfk.zzp(j);
            if (this.zzaa.zzb.zzb()) {
                jZzp2 = zzfk.zzp(zzak(this.zzaa));
            } else {
                jZzp2 = jZzp;
            }
            zzwt zzwtVar7 = this.zzaa.zzb;
            final zzba zzbaVar4 = new zzba(obj3, iZzs2, zzakVar3, obj4, i18, jZzp, jZzp2, zzwtVar7.zzb, zzwtVar7.zzc);
            this.zzn.zzd(11, new zzdz() { // from class: com.google.android.gms.internal.ads.zzkr
                @Override // com.google.android.gms.internal.ads.zzdz
                public final /* synthetic */ void zza(Object obj13) {
                    int i23 = zzla.zzd;
                    ((zzaz) obj13).zzo(zzbaVar3, zzbaVar4, i5);
                }
            });
        } else {
            i9 = i9;
            zEquals = zEquals;
        }
        if (zBooleanValue) {
            this.zzn.zzd(1, new zzdz() { // from class: com.google.android.gms.internal.ads.zzks
                @Override // com.google.android.gms.internal.ads.zzdz
                public final /* synthetic */ void zza(Object obj13) {
                    int i23 = zzla.zzd;
                    ((zzaz) obj13).zzc(zzakVar, iIntValue);
                }
            });
        }
        zzjdVar = zzmlVar2.zzf;
        zzjdVar2 = zzmlVar.zzf;
        if (zzjdVar != zzjdVar2) {
            zzeeVar = this.zzn;
            zzeeVar.zzd(10, new zzdz() { // from class: com.google.android.gms.internal.ads.zzkt
                @Override // com.google.android.gms.internal.ads.zzdz
                public final /* synthetic */ void zza(Object obj13) {
                    int i23 = zzla.zzd;
                    ((zzaz) obj13).zzn(zzmlVar.zzf);
                }
            });
            if (zzjdVar2 != null) {
                zzeeVar.zzd(10, new zzdz() { // from class: com.google.android.gms.internal.ads.zzjy
                    @Override // com.google.android.gms.internal.ads.zzdz
                    public final /* synthetic */ void zza(Object obj13) {
                        int i23 = zzla.zzd;
                        ((zzaz) obj13).zzm(zzmlVar.zzf);
                    }
                });
            }
        }
        zzaatVar = zzmlVar2.zzi;
        zzaatVar2 = zzmlVar.zzi;
        if (zzaatVar != zzaatVar2) {
            this.zzj.zzp(zzaatVar2.zze);
            this.zzn.zzd(2, new zzdz() { // from class: com.google.android.gms.internal.ads.zzjz
                @Override // com.google.android.gms.internal.ads.zzdz
                public final /* synthetic */ void zza(Object obj13) {
                    int i23 = zzla.zzd;
                    ((zzaz) obj13).zzd(zzmlVar.zzi.zzd);
                }
            });
        }
        if (!zEquals) {
            final zzan zzanVar2 = this.zzN;
            this.zzn.zzd(14, new zzdz() { // from class: com.google.android.gms.internal.ads.zzka
                @Override // com.google.android.gms.internal.ads.zzdz
                public final /* synthetic */ void zza(Object obj13) {
                    int i23 = zzla.zzd;
                    ((zzaz) obj13).zze(zzanVar2);
                }
            });
        }
        if (i11 != 0) {
            this.zzn.zzd(3, new zzdz() { // from class: com.google.android.gms.internal.ads.zzkb
                @Override // com.google.android.gms.internal.ads.zzdz
                public final /* synthetic */ void zza(Object obj13) {
                    int i23 = zzla.zzd;
                    ((zzaz) obj13).zzf(zzmlVar.zzg);
                }
            });
        }
        if (i10 == 0) {
            this.zzn.zzd(-1, new zzdz() { // from class: com.google.android.gms.internal.ads.zzkc
                @Override // com.google.android.gms.internal.ads.zzdz
                public final /* synthetic */ void zza(Object obj13) {
                    int i23 = zzla.zzd;
                    zzml zzmlVar6 = zzmlVar;
                    ((zzaz) obj13).zzh(zzmlVar6.zzl, zzmlVar6.zze);
                }
            });
        } else {
            this.zzn.zzd(-1, new zzdz() { // from class: com.google.android.gms.internal.ads.zzkc
                @Override // com.google.android.gms.internal.ads.zzdz
                public final /* synthetic */ void zza(Object obj13) {
                    int i23 = zzla.zzd;
                    zzml zzmlVar6 = zzmlVar;
                    ((zzaz) obj13).zzh(zzmlVar6.zzl, zzmlVar6.zze);
                }
            });
        }
        if (i10 != 0) {
            this.zzn.zzd(4, new zzdz() { // from class: com.google.android.gms.internal.ads.zzkd
                @Override // com.google.android.gms.internal.ads.zzdz
                public final /* synthetic */ void zza(Object obj13) {
                    int i23 = zzla.zzd;
                    ((zzaz) obj13).zzi(zzmlVar.zze);
                }
            });
        }
        if (i9 == 0) {
            this.zzn.zzd(5, new zzdz() { // from class: com.google.android.gms.internal.ads.zzke
                @Override // com.google.android.gms.internal.ads.zzdz
                public final /* synthetic */ void zza(Object obj13) {
                    int i23 = zzla.zzd;
                    zzml zzmlVar6 = zzmlVar;
                    ((zzaz) obj13).zzj(zzmlVar6.zzl, zzmlVar6.zzm);
                }
            });
        } else {
            this.zzn.zzd(5, new zzdz() { // from class: com.google.android.gms.internal.ads.zzke
                @Override // com.google.android.gms.internal.ads.zzdz
                public final /* synthetic */ void zza(Object obj13) {
                    int i23 = zzla.zzd;
                    zzml zzmlVar6 = zzmlVar;
                    ((zzaz) obj13).zzj(zzmlVar6.zzl, zzmlVar6.zzm);
                }
            });
        }
        if (zzmlVar2.zzn != zzmlVar.zzn) {
            this.zzn.zzd(6, new zzdz() { // from class: com.google.android.gms.internal.ads.zzkf
                @Override // com.google.android.gms.internal.ads.zzdz
                public final /* synthetic */ void zza(Object obj13) {
                    int i23 = zzla.zzd;
                    ((zzaz) obj13).zzk(zzmlVar.zzn);
                }
            });
        }
        if (zzmlVar2.zzj() != zzmlVar.zzj()) {
            this.zzn.zzd(7, new zzdz() { // from class: com.google.android.gms.internal.ads.zzkg
                @Override // com.google.android.gms.internal.ads.zzdz
                public final /* synthetic */ void zza(Object obj13) {
                    int i23 = zzla.zzd;
                    ((zzaz) obj13).zzl(zzmlVar.zzj());
                }
            });
        }
        if (!zzmlVar2.zzo.equals(zzmlVar.zzo)) {
            this.zzn.zzd(12, new zzdz() { // from class: com.google.android.gms.internal.ads.zzkh
                @Override // com.google.android.gms.internal.ads.zzdz
                public final /* synthetic */ void zza(Object obj13) {
                    int i23 = zzla.zzd;
                    ((zzaz) obj13).zzp(zzmlVar.zzo);
                }
            });
        }
        zzaxVar = this.zzM;
        zzbbVar = this.zzg;
        zzax zzaxVar4 = this.zzc;
        String str4 = zzfk.zza;
        boolean zZzx2 = zzbbVar.zzx();
        zzfVar = (zzf) zzbbVar;
        zzbfVarZzq2 = zzfVar.zzq();
        if (!zzbfVarZzq2.zzg()) {
            zzaxVar2 = zzaxVar;
            if (zzbfVarZzq2.zzb(zzfVar.zzs(), zzfVar.zza, 0L).zzh) {
            }
            zzbfVarZzq3 = zzfVar.zzq();
            if (zzbfVarZzq3.zzg()) {
                i12 = -1;
                r15 = 0;
                z7 = false;
            } else {
                int iZzs5 = zzfVar.zzs();
                zzfVar.zzl();
                zzfVar.zzm();
                r15 = 0;
                r15 = 0;
                iZzi = zzbfVarZzq3.zzi(iZzs5, 0, false);
                i12 = -1;
                if (iZzi != -1) {
                    z7 = true;
                } else {
                    z7 = false;
                }
            }
            Zzq = zzfVar.zzq();
            if (Zzq.zzg()) {
                r5 = r15;
            } else {
                iZzs = zzfVar.zzs();
                zzfVar.zzl();
                zzfVar.zzm();
                if (Zzq.zzh(iZzs, r15, r15) != i12) {
                    r5 = 1;
                } else {
                    r5 = r15;
                }
            }
            zzbfVarZzq4 = zzfVar.zzq();
            if (!zzbfVarZzq4.zzg()) {
                zzbbVar2 = zzbbVar;
                j2 = 0;
                if (zzbfVarZzq4.zzb(zzfVar.zzs(), zzfVar.zza, 0L).zzb()) {
                }
                zzbfVarZzq5 = zzfVar.zzq();
                if (zzbfVarZzq5.zzg()) {
                    z8 = false;
                } else {
                    z8 = false;
                }
                zZzg = zzbbVar2.zzq().zzg();
                zzaw zzawVar5 = new zzaw();
                zzawVar5.zzd(zzaxVar4);
                boolean z119 = !zZzx2;
                zzawVar5.zzb(4, z119);
                if (z6) {
                    z9 = false;
                } else {
                    z9 = false;
                }
                zzawVar5.zzb(5, z9);
                if (z7) {
                    z10 = false;
                } else {
                    z10 = false;
                }
                zzawVar5.zzb(6, z10);
                if (zZzg) {
                    i13 = 7;
                    z11 = false;
                } else {
                    i13 = 7;
                    z11 = false;
                }
                zzawVar5.zzb(i13, z11);
                if (r5 != 0) {
                    z12 = false;
                } else {
                    z12 = false;
                }
                zzawVar5.zzb(8, z12);
                if (zZzg) {
                    z13 = false;
                } else {
                    z13 = false;
                }
                zzawVar5.zzb(9, z13);
                zzawVar5.zzb(10, z119);
                if (z6) {
                    i14 = 11;
                    z14 = false;
                } else {
                    i14 = 11;
                    z14 = false;
                }
                zzawVar5.zzb(i14, z14);
                if (z6) {
                    i15 = 12;
                    z15 = false;
                } else {
                    i15 = 12;
                    z15 = false;
                }
                zzawVar5.zzb(i15, z15);
                zzaxVarZze = zzawVar5.zze();
                this.zzM = zzaxVarZze;
                if (!zzaxVarZze.equals(zzaxVar2)) {
                    this.zzn.zzd(13, new zzdz() { // from class: com.google.android.gms.internal.ads.zzkj
                        @Override // com.google.android.gms.internal.ads.zzdz
                        public final /* synthetic */ void zza(Object obj13) {
                            this.zza.zzN((zzaz) obj13);
                        }
                    });
                }
                this.zzn.zze();
                boolean z1110 = zzmlVar2.zzp;
                boolean z1111 = zzmlVar.zzp;
            }
            zzbbVar2 = zzbbVar;
            j2 = 0;
            zzbfVarZzq5 = zzfVar.zzq();
            if (zzbfVarZzq5.zzg()) {
                z8 = false;
            } else {
                z8 = false;
            }
            zZzg = zzbbVar2.zzq().zzg();
            zzaw zzawVar6 = new zzaw();
            zzawVar6.zzd(zzaxVar4);
            boolean z1112 = !zZzx2;
            zzawVar6.zzb(4, z1112);
            if (z6) {
                z9 = false;
            } else {
                z9 = false;
            }
            zzawVar6.zzb(5, z9);
            if (z7) {
                z10 = false;
            } else {
                z10 = false;
            }
            zzawVar6.zzb(6, z10);
            if (zZzg) {
                i13 = 7;
                z11 = false;
            } else {
                i13 = 7;
                z11 = false;
            }
            zzawVar6.zzb(i13, z11);
            if (r5 != 0) {
                z12 = false;
            } else {
                z12 = false;
            }
            zzawVar6.zzb(8, z12);
            if (zZzg) {
                z13 = false;
            } else {
                z13 = false;
            }
            zzawVar6.zzb(9, z13);
            zzawVar6.zzb(10, z1112);
            if (z6) {
                i14 = 11;
                z14 = false;
            } else {
                i14 = 11;
                z14 = false;
            }
            zzawVar6.zzb(i14, z14);
            if (z6) {
                i15 = 12;
                z15 = false;
            } else {
                i15 = 12;
                z15 = false;
            }
            zzawVar6.zzb(i15, z15);
            zzaxVarZze = zzawVar6.zze();
            this.zzM = zzaxVarZze;
            if (!zzaxVarZze.equals(zzaxVar2)) {
                this.zzn.zzd(13, new zzdz() { // from class: com.google.android.gms.internal.ads.zzkj
                    @Override // com.google.android.gms.internal.ads.zzdz
                    public final /* synthetic */ void zza(Object obj13) {
                        this.zza.zzN((zzaz) obj13);
                    }
                });
            }
            this.zzn.zze();
            boolean z1113 = zzmlVar2.zzp;
            boolean z1114 = zzmlVar.zzp;
        }
        zzaxVar2 = zzaxVar;
        zzbfVarZzq3 = zzfVar.zzq();
        if (zzbfVarZzq3.zzg()) {
            i12 = -1;
            r15 = 0;
            z7 = false;
        } else {
            int iZzs6 = zzfVar.zzs();
            zzfVar.zzl();
            zzfVar.zzm();
            r15 = 0;
            r15 = 0;
            iZzi = zzbfVarZzq3.zzi(iZzs6, 0, false);
            i12 = -1;
            if (iZzi != -1) {
                z7 = true;
            } else {
                z7 = false;
            }
        }
        Zzq = zzfVar.zzq();
        if (Zzq.zzg()) {
            r5 = r15;
        } else {
            iZzs = zzfVar.zzs();
            zzfVar.zzl();
            zzfVar.zzm();
            if (Zzq.zzh(iZzs, r15, r15) != i12) {
                r5 = 1;
            } else {
                r5 = r15;
            }
        }
        zzbfVarZzq4 = zzfVar.zzq();
        if (!zzbfVarZzq4.zzg()) {
            zzbbVar2 = zzbbVar;
            j2 = 0;
            if (zzbfVarZzq4.zzb(zzfVar.zzs(), zzfVar.zza, 0L).zzb()) {
            }
            zzbfVarZzq5 = zzfVar.zzq();
            if (zzbfVarZzq5.zzg()) {
                z8 = false;
            } else {
                z8 = false;
            }
            zZzg = zzbbVar2.zzq().zzg();
            zzaw zzawVar7 = new zzaw();
            zzawVar7.zzd(zzaxVar4);
            boolean z1115 = !zZzx2;
            zzawVar7.zzb(4, z1115);
            if (z6) {
                z9 = false;
            } else {
                z9 = false;
            }
            zzawVar7.zzb(5, z9);
            if (z7) {
                z10 = false;
            } else {
                z10 = false;
            }
            zzawVar7.zzb(6, z10);
            if (zZzg) {
                i13 = 7;
                z11 = false;
            } else {
                i13 = 7;
                z11 = false;
            }
            zzawVar7.zzb(i13, z11);
            if (r5 != 0) {
                z12 = false;
            } else {
                z12 = false;
            }
            zzawVar7.zzb(8, z12);
            if (zZzg) {
                z13 = false;
            } else {
                z13 = false;
            }
            zzawVar7.zzb(9, z13);
            zzawVar7.zzb(10, z1115);
            if (z6) {
                i14 = 11;
                z14 = false;
            } else {
                i14 = 11;
                z14 = false;
            }
            zzawVar7.zzb(i14, z14);
            if (z6) {
                i15 = 12;
                z15 = false;
            } else {
                i15 = 12;
                z15 = false;
            }
            zzawVar7.zzb(i15, z15);
            zzaxVarZze = zzawVar7.zze();
            this.zzM = zzaxVarZze;
            if (!zzaxVarZze.equals(zzaxVar2)) {
                this.zzn.zzd(13, new zzdz() { // from class: com.google.android.gms.internal.ads.zzkj
                    @Override // com.google.android.gms.internal.ads.zzdz
                    public final /* synthetic */ void zza(Object obj13) {
                        this.zza.zzN((zzaz) obj13);
                    }
                });
            }
            this.zzn.zze();
            boolean z1116 = zzmlVar2.zzp;
            boolean z1117 = zzmlVar.zzp;
        }
        zzbbVar2 = zzbbVar;
        j2 = 0;
        zzbfVarZzq5 = zzfVar.zzq();
        if (zzbfVarZzq5.zzg()) {
            z8 = false;
        } else {
            z8 = false;
        }
        zZzg = zzbbVar2.zzq().zzg();
        zzaw zzawVar8 = new zzaw();
        zzawVar8.zzd(zzaxVar4);
        boolean z1118 = !zZzx2;
        zzawVar8.zzb(4, z1118);
        if (z6) {
            z9 = false;
        } else {
            z9 = false;
        }
        zzawVar8.zzb(5, z9);
        if (z7) {
            z10 = false;
        } else {
            z10 = false;
        }
        zzawVar8.zzb(6, z10);
        if (zZzg) {
            i13 = 7;
            z11 = false;
        } else {
            i13 = 7;
            z11 = false;
        }
        zzawVar8.zzb(i13, z11);
        if (r5 != 0) {
            z12 = false;
        } else {
            z12 = false;
        }
        zzawVar8.zzb(8, z12);
        if (zZzg) {
            z13 = false;
        } else {
            z13 = false;
        }
        zzawVar8.zzb(9, z13);
        zzawVar8.zzb(10, z1118);
        if (z6) {
            i14 = 11;
            z14 = false;
        } else {
            i14 = 11;
            z14 = false;
        }
        zzawVar8.zzb(i14, z14);
        if (z6) {
            i15 = 12;
            z15 = false;
        } else {
            i15 = 12;
            z15 = false;
        }
        zzawVar8.zzb(i15, z15);
        zzaxVarZze = zzawVar8.zze();
        this.zzM = zzaxVarZze;
        if (!zzaxVarZze.equals(zzaxVar2)) {
            this.zzn.zzd(13, new zzdz() { // from class: com.google.android.gms.internal.ads.zzkj
                @Override // com.google.android.gms.internal.ads.zzdz
                public final /* synthetic */ void zza(Object obj13) {
                    this.zza.zzN((zzaz) obj13);
                }
            });
        }
        this.zzn.zze();
        boolean z1119 = zzmlVar2.zzp;
        boolean z11110 = zzmlVar.zzp;
    }

    private static long zzak(zzml zzmlVar) {
        zzbe zzbeVar = new zzbe();
        zzbd zzbdVar = new zzbd();
        zzbf zzbfVar = zzmlVar.zza;
        zzbfVar.zzo(zzmlVar.zzb.zza, zzbdVar);
        long j = zzmlVar.zzc;
        if (j != -9223372036854775807L) {
            return j;
        }
        long j2 = zzbfVar.zzb(zzbdVar.zzc, zzbeVar, 0L).zzl;
        return 0L;
    }

    /* JADX WARN: Code duplicated, block: B:25:0x0097  */
    private final zzml zzal(zzml zzmlVar, zzbf zzbfVar, Pair pair) {
        boolean z;
        zzgsj.zza(zzbfVar.zzg() || pair != null);
        zzbf zzbfVar2 = zzmlVar.zza;
        long jZzah = zzah(zzmlVar);
        zzml zzmlVarZzd = zzmlVar.zzd(zzbfVar);
        if (zzbfVar.zzg()) {
            zzwt zzwtVarZzb = zzml.zzb();
            long jZzq = zzfk.zzq(this.zzac);
            zzml zzmlVarZzh = zzmlVarZzd.zzc(zzwtVarZzb, jZzq, jZzq, jZzq, 0L, zzyw.zza, this.zzb, zzgvm.zzi()).zzh(zzwtVarZzb);
            zzmlVarZzh.zzq = zzmlVarZzh.zzs;
            return zzmlVarZzh;
        }
        zzwt zzwtVar = zzmlVarZzd.zzb;
        Object obj = zzwtVar.zza;
        String str = zzfk.zza;
        boolean zEquals = obj.equals(pair.first);
        zzwt zzwtVar2 = !zEquals ? new zzwt(pair.first, -1L) : zzwtVar;
        long jLongValue = ((Long) pair.second).longValue();
        long jZzq2 = zzfk.zzq(jZzah);
        if (zzbfVar2.zzg()) {
            z = true;
        } else {
            zzbd zzbdVar = this.zzp;
            zzbfVar2.zzo(obj, zzbdVar);
            if (zEquals && jZzq2 - jLongValue == 1) {
                zzbd zzbdVarZzo = zzbfVar2.zzo(obj, zzbdVar);
                z = true;
                if (jZzq2 == zzbdVarZzo.zzd) {
                    jZzq2--;
                }
            } else {
                z = true;
            }
        }
        if (!zEquals || jLongValue < jZzq2) {
            zzgsj.zzi(zzwtVar2.zzb() ^ z);
            zzwt zzwtVar3 = zzwtVar2;
            zzml zzmlVarZzh2 = zzmlVarZzd.zzc(zzwtVar3, jLongValue, jLongValue, jLongValue, 0L, !zEquals ? zzyw.zza : zzmlVarZzd.zzh, !zEquals ? this.zzb : zzmlVarZzd.zzi, !zEquals ? zzgvm.zzi() : zzmlVarZzd.zzj).zzh(zzwtVar3);
            zzmlVarZzh2.zzq = jLongValue;
            return zzmlVarZzh2;
        }
        if (jLongValue != jZzq2) {
            zzgsj.zzi(zzwtVar2.zzb() ^ z);
            long jMax = Math.max(0L, zzmlVarZzd.zzr - (jLongValue - jZzq2));
            long j = zzmlVarZzd.zzq;
            if (zzmlVarZzd.zzk.equals(zzwtVar)) {
                j = jLongValue + jMax;
            }
            zzml zzmlVarZzc = zzmlVarZzd.zzc(zzwtVar2, jLongValue, jLongValue, jLongValue, jMax, zzmlVarZzd.zzh, zzmlVarZzd.zzi, zzmlVarZzd.zzj);
            zzmlVarZzc.zzq = j;
            return zzmlVarZzc;
        }
        int iZze = zzbfVar.zze(zzmlVarZzd.zzk.zza);
        if (iZze != -1) {
            zzbd zzbdVar2 = this.zzp;
            if (zzbfVar.zzd(iZze, zzbdVar2, false).zzc == zzbfVar.zzo(zzwtVar2.zza, zzbdVar2).zzc) {
                return zzmlVarZzd;
            }
        }
        Object obj2 = zzwtVar2.zza;
        zzbd zzbdVar3 = this.zzp;
        zzbfVar.zzo(obj2, zzbdVar3);
        long jZzh = zzwtVar2.zzb() ? zzbdVar3.zzh(zzwtVar2.zzb, zzwtVar2.zzc) : zzbdVar3.zzd;
        zzwt zzwtVar4 = zzwtVar2;
        zzml zzmlVarZzh3 = zzmlVarZzd.zzc(zzwtVar4, zzmlVarZzd.zzs, zzmlVarZzd.zzs, zzmlVarZzd.zzd, jZzh - zzmlVarZzd.zzs, zzmlVarZzd.zzh, zzmlVarZzd.zzi, zzmlVarZzd.zzj).zzh(zzwtVar4);
        zzmlVarZzh3.zzq = jZzh;
        return zzmlVarZzh3;
    }

    private static zzml zzam(zzml zzmlVar, int i) {
        zzml zzmlVarZze = zzmlVar.zze(i);
        return (i == 1 || i == 4) ? zzmlVarZze.zzg(false) : zzmlVarZze;
    }

    private final Pair zzan(zzbf zzbfVar, int i, long j) {
        if (zzbfVar.zzg()) {
            this.zzab = i;
            if (j == -9223372036854775807L) {
                j = 0;
            }
            this.zzac = j;
            return null;
        }
        if (i == -1 || i >= zzbfVar.zza()) {
            i = zzbfVar.zzk(false);
            long j2 = zzbfVar.zzb(i, this.zza, 0L).zzl;
            j = zzfk.zzp(0L);
        }
        return zzbfVar.zzm(this.zza, this.zzp, i, zzfk.zzq(j));
    }

    private final long zzao(zzbf zzbfVar, zzwt zzwtVar, long j) {
        zzbfVar.zzo(zzwtVar.zza, this.zzp);
        return j;
    }

    private final zzmp zzap(zzmo zzmoVar) {
        int iZzag = zzag(this.zzaa);
        zzbf zzbfVar = this.zzaa.zza;
        if (iZzag == -1) {
            iZzag = 0;
        }
        zzdo zzdoVar = this.zzv;
        zzln zzlnVar = this.zzm;
        return new zzmp(zzlnVar, zzmoVar, zzbfVar, iZzag, zzdoVar, zzlnVar.zzn());
    }

    private final void zzaq(Object obj) {
        Object obj2 = this.zzO;
        boolean z = false;
        if (obj2 != null && obj2 != obj) {
            z = true;
        }
        boolean zZzl = this.zzm.zzl(obj, z ? this.zzA : -9223372036854775807L);
        if (z) {
            Object obj3 = this.zzO;
            Surface surface = this.zzP;
            if (obj3 == surface) {
                surface.release();
                this.zzP = null;
            }
        }
        this.zzO = obj;
        if (zZzl) {
            return;
        }
        zzP(zzjd.zzc(new zzlo(3), 1003));
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: zzar, reason: merged with bridge method [inline-methods] */
    public final void zzS(final int i, final int i2) {
        if (i == this.zzR.zza() && i2 == this.zzR.zzb()) {
            return;
        }
        this.zzR = new zzet(i, i2);
        zzee zzeeVar = this.zzn;
        zzeeVar.zzd(24, new zzdz() { // from class: com.google.android.gms.internal.ads.zzkk
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
                int i3 = zzla.zzd;
                ((zzaz) obj).zzu(i, i2);
            }
        });
        zzeeVar.zze();
        zzau(2, 14, new zzet(i, i2));
    }

    private final void zzas() {
        int iZzh = zzh();
        if (iZzh != 2 && iZzh != 3) {
            this.zzy.zzb(false);
            this.zzz.zza(false);
        } else {
            zzat();
            boolean z = this.zzaa.zzp;
            this.zzy.zzb(zzk());
            this.zzz.zza(zzk());
        }
    }

    private final void zzat() {
        this.zze.zzd();
        Looper looper = this.zzt;
        if (Thread.currentThread() != looper.getThread()) {
            Object[] objArr = {Thread.currentThread().getName(), looper.getThread().getName()};
            String str = zzfk.zza;
            String str2 = String.format(Locale.US, "Player is accessed on the wrong thread.\nCurrent thread: '%s'\nExpected thread: '%s'\nSee https://developer.android.com/guide/topics/media/issues/player-accessed-on-wrong-thread", objArr);
            if (this.zzV) {
                throw new IllegalStateException(str2);
            }
            zzef.zzd("ExoPlayerImpl", str2, this.zzW ? null : new IllegalStateException());
            this.zzW = true;
        }
    }

    private final void zzau(int i, int i2, Object obj) {
        zzmt[] zzmtVarArr = this.zzh;
        int length = zzmtVarArr.length;
        for (int i3 = 0; i3 < 2; i3++) {
            zzmt zzmtVar = zzmtVarArr[i3];
            if (i == -1 || zzmtVar.zza() == i) {
                zzmp zzmpVarZzap = zzap(zzmtVar);
                zzmpVarZzap.zzb(i2);
                zzmpVarZzap.zzd(obj);
                zzmpVarZzap.zzg();
            }
        }
        zzmt[] zzmtVarArr2 = this.zzi;
        int length2 = zzmtVarArr2.length;
        for (int i4 = 0; i4 < 2; i4++) {
            zzmt zzmtVar2 = zzmtVarArr2[i4];
            if (zzmtVar2 != null && (i == -1 || zzmtVar2.zza() == i)) {
                zzmp zzmpVarZzap2 = zzap(zzmtVar2);
                zzmpVarZzap2.zzb(i2);
                zzmpVarZzap2.zzd(obj);
                zzmpVarZzap2.zzg();
            }
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbb
    public final long zzA() {
        zzat();
        return zzah(this.zzaa);
    }

    @Override // com.google.android.gms.internal.ads.zzbb
    public final void zzB(float f) {
        zzat();
        String str = zzfk.zza;
        final float fMax = Math.max(0.0f, Math.min(f, 1.0f));
        if (this.zzT == fMax) {
            return;
        }
        this.zzT = fMax;
        this.zzm.zzj(fMax);
        zzee zzeeVar = this.zzn;
        zzeeVar.zzd(22, new zzdz() { // from class: com.google.android.gms.internal.ads.zzkp
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
                int i = zzla.zzd;
                ((zzaz) obj).zzr(fMax);
            }
        });
        zzeeVar.zze();
    }

    @Override // com.google.android.gms.internal.ads.zzbb
    public final void zzC(Surface surface) {
        zzat();
        zzaq(surface);
        int i = surface == null ? 0 : -1;
        zzS(i, i);
    }

    @Override // com.google.android.gms.internal.ads.zzjo
    public final void zzD(zzni zzniVar) {
        this.zzs.zzv(zzniVar);
    }

    @Override // com.google.android.gms.internal.ads.zzjo
    public final void zzE(zzni zzniVar) {
        zzat();
        this.zzs.zzw(zzniVar);
    }

    @Override // com.google.android.gms.internal.ads.zzjo
    public final int zzF() {
        zzat();
        int length = this.zzh.length;
        return 2;
    }

    /* JADX WARN: Code duplicated, block: B:18:0x0097  */
    @Override // com.google.android.gms.internal.ads.zzjo
    public final void zzG(zzwv zzwvVar) {
        zzat();
        List listSingletonList = Collections.singletonList(zzwvVar);
        zzat();
        zzat();
        zzag(this.zzaa);
        zzu();
        this.zzG++;
        List list = this.zzq;
        list.clear();
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < listSingletonList.size(); i++) {
            zzmh zzmhVar = new zzmh((zzwv) listSingletonList.get(i), this.zzr);
            arrayList.add(zzmhVar);
            list.add(i, new zzkw(zzmhVar.zzb, zzmhVar.zza));
        }
        this.zzad = this.zzad.zzg().zzf(0, arrayList.size());
        zzmr zzmrVar = new zzmr(list, this.zzad);
        if (!zzmrVar.zzg() && zzmrVar.zza() < 0) {
            throw new zzw(zzmrVar, -1, -9223372036854775807L);
        }
        int iZzk = zzmrVar.zzk(false);
        zzml zzmlVarZzal = zzal(this.zzaa, zzmrVar, zzan(zzmrVar, iZzk, -9223372036854775807L));
        int i2 = zzmlVarZzal.zze;
        if (i2 == 1) {
            i2 = 1;
        } else if (zzmrVar.zzg()) {
            i2 = 4;
        } else if (iZzk != -1) {
            if (iZzk >= zzmrVar.zza()) {
                i2 = 4;
            } else {
                i2 = 2;
            }
        }
        zzml zzmlVarZzam = zzam(zzmlVarZzal, i2);
        this.zzm.zzy(arrayList, iZzk, zzfk.zzq(-9223372036854775807L), this.zzad);
        zzaj(zzmlVarZzam, 0, (this.zzaa.zzb.zza.equals(zzmlVarZzam.zzb.zza) || this.zzaa.zza.zzg()) ? false : true, 4, zzai(zzmlVarZzam), -1, false);
    }

    @Override // com.google.android.gms.internal.ads.zzjo
    public final void zzH() {
        String hexString = Integer.toHexString(System.identityHashCode(this));
        String str = zzfk.zza;
        String strZza = zzal.zza();
        int length = String.valueOf(hexString).length();
        StringBuilder sb = new StringBuilder(length + 33 + String.valueOf(str).length() + 3 + String.valueOf(strZza).length() + 1);
        sb.append("Release ");
        sb.append(hexString);
        sb.append(" [AndroidXMedia3/1.9.0] [");
        sb.append(str);
        sb.append("] [");
        sb.append(strZza);
        sb.append("]");
        zzef.zzb("ExoPlayerImpl", sb.toString());
        zzat();
        this.zzy.zzb(false);
        this.zzz.zza(false);
        zzkz zzkzVar = this.zzD;
        if (zzkzVar != null && Build.VERSION.SDK_INT >= 34) {
            zzkzVar.zza();
        }
        this.zzC.zza();
        if (!this.zzm.zzm()) {
            zzee zzeeVar = this.zzn;
            zzeeVar.zzd(10, zzko.zza);
            zzeeVar.zze();
        }
        this.zzn.zzf();
        this.zzk.zzl(null);
        zzabb zzabbVar = this.zzu;
        zznf zznfVar = this.zzs;
        zzabbVar.zzg(zznfVar);
        boolean z = this.zzaa.zzp;
        zzml zzmlVarZzam = zzam(this.zzaa, 1);
        this.zzaa = zzmlVarZzam;
        zzml zzmlVarZzh = zzmlVarZzam.zzh(zzmlVarZzam.zzb);
        this.zzaa = zzmlVarZzh;
        zzmlVarZzh.zzq = zzmlVarZzh.zzs;
        this.zzaa.zzr = 0L;
        zznfVar.zzy();
        Surface surface = this.zzP;
        if (surface != null) {
            surface.release();
            this.zzP = null;
        }
        int i = zzcz.zza;
        this.zzY = true;
    }

    public final zzjd zzI() {
        zzat();
        return this.zzaa.zzf;
    }

    final /* synthetic */ void zzJ(zzaz zzazVar, zzs zzsVar) {
        zzazVar.zza(this.zzg, new zzay(zzsVar));
    }

    final /* synthetic */ void zzK(final zzlk zzlkVar) {
        this.zzk.zzm(new Runnable() { // from class: com.google.android.gms.internal.ads.zzkm
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zzO(zzlkVar);
            }
        });
    }

    final /* synthetic */ void zzL(int i, final int i2) {
        zzat();
        Integer numValueOf = Integer.valueOf(i2);
        zzau(1, 10, numValueOf);
        zzau(2, 10, numValueOf);
        zzdz zzdzVar = new zzdz() { // from class: com.google.android.gms.internal.ads.zzkl
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
                int i3 = zzla.zzd;
                ((zzaz) obj).zzq(i2);
            }
        };
        zzee zzeeVar = this.zzn;
        zzeeVar.zzd(21, zzdzVar);
        zzeeVar.zze();
    }

    final /* synthetic */ void zzM() {
        String str = zzfk.zza;
        int iGenerateAudioSessionId = zzcj.zza(this.zzf).generateAudioSessionId();
        if (iGenerateAudioSessionId == -1) {
            iGenerateAudioSessionId = 0;
        }
        this.zzB.zzb(Integer.valueOf(iGenerateAudioSessionId));
    }

    final /* synthetic */ void zzN(zzaz zzazVar) {
        zzazVar.zzg(this.zzM);
    }

    final /* synthetic */ void zzO(zzlk zzlkVar) {
        int i;
        long j;
        boolean z;
        int i2 = this.zzG - zzlkVar.zzb;
        this.zzG = i2;
        boolean z2 = true;
        if (zzlkVar.zzc) {
            this.zzH = zzlkVar.zzd;
            this.zzI = true;
        }
        if (i2 == 0) {
            zzbf zzbfVar = zzlkVar.zza.zza;
            int iZzs = -1;
            if (!this.zzaa.zza.zzg() && zzbfVar.zzg()) {
                this.zzab = -1;
                this.zzac = 0L;
            }
            if (!zzbfVar.zzg()) {
                List listZzw = ((zzmr) zzbfVar).zzw();
                int size = listZzw.size();
                List list = this.zzq;
                zzgsj.zzi(size == list.size());
                for (int i3 = 0; i3 < listZzw.size(); i3++) {
                    ((zzkw) list.get(i3)).zzc((zzbf) listZzw.get(i3));
                }
            }
            long j2 = -9223372036854775807L;
            if (this.zzI) {
                boolean z3 = zzlkVar.zza.zza.zzg() && this.zzaa.zza.zzg();
                boolean zEquals = zzlkVar.zza.zzb.equals(this.zzaa.zzb);
                long j3 = zzlkVar.zza.zzd;
                long j4 = this.zzaa.zzs;
                if (z3 || (zEquals && j3 == j4)) {
                    z2 = false;
                }
                if (z2) {
                    iZzs = zzs();
                    if (zzbfVar.zzg() || zzlkVar.zza.zzb.zzb()) {
                        j2 = zzlkVar.zza.zzd;
                    } else {
                        zzml zzmlVar = zzlkVar.zza;
                        zzwt zzwtVar = zzmlVar.zzb;
                        long j5 = zzmlVar.zzd;
                        zzao(zzbfVar, zzwtVar, j5);
                        j2 = j5;
                    }
                }
                z = z2;
                long j6 = j2;
                i = iZzs;
                j = j6;
            } else {
                i = -1;
                j = -9223372036854775807L;
                z = false;
            }
            this.zzI = false;
            zzaj(zzlkVar.zza, 1, z, this.zzH, j, i, false);
        }
    }

    final /* synthetic */ void zzQ(SurfaceTexture surfaceTexture) {
        Surface surface = new Surface(surfaceTexture);
        zzaq(surface);
        this.zzP = surface;
    }

    final /* synthetic */ void zzR(Object obj) {
        zzaq(null);
    }

    final /* synthetic */ void zzT(int i, int i2, Object obj) {
        zzau(1, 19, obj);
    }

    final /* synthetic */ zzee zzU() {
        return this.zzn;
    }

    final /* synthetic */ zznf zzV() {
        return this.zzs;
    }

    final /* synthetic */ Looper zzW() {
        return this.zzt;
    }

    final /* synthetic */ zzdo zzX() {
        return this.zzv;
    }

    final /* synthetic */ zzdm zzY() {
        return this.zzB;
    }

    final /* synthetic */ zzjq zzZ() {
        return this.zzE;
    }

    final /* synthetic */ zzjq zzaa() {
        return this.zzF;
    }

    final /* synthetic */ Object zzab() {
        return this.zzO;
    }

    final /* synthetic */ boolean zzac() {
        return this.zzU;
    }

    final /* synthetic */ void zzad(boolean z) {
        this.zzU = z;
    }

    final /* synthetic */ boolean zzae() {
        return this.zzY;
    }

    @Override // com.google.android.gms.internal.ads.zzf
    protected final void zzc(int i, long j, int i2, boolean z) {
        zzat();
        if (i == -1) {
            return;
        }
        zzgsj.zza(i >= 0);
        zzbf zzbfVar = this.zzaa.zza;
        if (zzbfVar.zzg() || i < zzbfVar.zza()) {
            this.zzs.zzA();
            this.zzG++;
            if (zzx()) {
                zzef.zzc("ExoPlayerImpl", "seekTo ignored because an ad is playing");
                zzlk zzlkVar = new zzlk(this.zzaa);
                zzlkVar.zza(1);
                this.zzl.zza(zzlkVar);
                return;
            }
            zzml zzmlVarZzam = this.zzaa;
            int i3 = zzmlVarZzam.zze;
            if (i3 == 3 || (i3 == 4 && !zzbfVar.zzg())) {
                zzmlVarZzam = zzam(this.zzaa, 2);
            }
            int iZzs = zzs();
            zzml zzmlVarZzal = zzal(zzmlVarZzam, zzbfVar, zzan(zzbfVar, i, j));
            this.zzm.zzf(zzbfVar, i, zzfk.zzq(j));
            zzaj(zzmlVarZzal, 0, true, 1, zzai(zzmlVarZzal), iZzs, false);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbb
    public final Looper zzd() {
        return this.zzt;
    }

    @Override // com.google.android.gms.internal.ads.zzbb
    public final void zzf(zzaz zzazVar) {
        zzat();
        zzazVar.getClass();
        this.zzn.zzc(zzazVar);
    }

    @Override // com.google.android.gms.internal.ads.zzbb
    public final void zzg() {
        zzat();
        zzml zzmlVar = this.zzaa;
        if (zzmlVar.zze != 1) {
            return;
        }
        zzml zzmlVarZzf = zzmlVar.zzf(null);
        zzml zzmlVarZzam = zzam(zzmlVarZzf, true != zzmlVarZzf.zza.zzg() ? 2 : 4);
        this.zzG++;
        this.zzm.zzd();
        zzaj(zzmlVarZzam, 1, false, 5, -9223372036854775807L, -1, false);
    }

    @Override // com.google.android.gms.internal.ads.zzbb
    public final int zzh() {
        zzat();
        return this.zzaa.zze;
    }

    @Override // com.google.android.gms.internal.ads.zzbb
    public final int zzi() {
        zzat();
        return this.zzaa.zzn;
    }

    @Override // com.google.android.gms.internal.ads.zzbb
    public final void zzj(boolean z) {
        zzat();
        zzml zzmlVar = this.zzaa;
        int i = zzmlVar.zzn;
        int i2 = 0;
        if (i == 1) {
            if (z) {
                i = 1;
            } else {
                i = 1;
                i2 = 1;
            }
        }
        if (zzmlVar.zzl == z && i == i2 && zzmlVar.zzm == 1) {
            return;
        }
        this.zzG++;
        boolean z2 = zzmlVar.zzp;
        zzml zzmlVarZzi = zzmlVar.zzi(z, 1, i2);
        this.zzm.zze(z, 1, i2);
        zzaj(zzmlVarZzi, 0, false, 5, -9223372036854775807L, -1, false);
    }

    @Override // com.google.android.gms.internal.ads.zzbb
    public final boolean zzk() {
        zzat();
        return this.zzaa.zzl;
    }

    @Override // com.google.android.gms.internal.ads.zzbb
    public final int zzl() {
        zzat();
        return 0;
    }

    @Override // com.google.android.gms.internal.ads.zzbb
    public final boolean zzm() {
        zzat();
        return false;
    }

    @Override // com.google.android.gms.internal.ads.zzbb
    public final zzav zzn() {
        zzat();
        return this.zzaa.zzo;
    }

    @Override // com.google.android.gms.internal.ads.zzbb
    public final void zzo() {
        zzat();
        zzP(null);
        new zzcz(zzgvm.zzi(), this.zzaa.zzs);
    }

    @Override // com.google.android.gms.internal.ads.zzbb
    public final zzbn zzp() {
        zzat();
        return this.zzaa.zzi.zzd;
    }

    @Override // com.google.android.gms.internal.ads.zzbb
    public final zzbf zzq() {
        zzat();
        return this.zzaa.zza;
    }

    @Override // com.google.android.gms.internal.ads.zzbb
    public final int zzr() {
        zzat();
        if (!this.zzaa.zza.zzg()) {
            zzml zzmlVar = this.zzaa;
            return zzmlVar.zza.zze(zzmlVar.zzb.zza);
        }
        int i = this.zzab;
        if (i == -1) {
            return 0;
        }
        return i;
    }

    @Override // com.google.android.gms.internal.ads.zzbb
    public final int zzs() {
        zzat();
        int iZzag = zzag(this.zzaa);
        if (iZzag == -1) {
            return 0;
        }
        return iZzag;
    }

    @Override // com.google.android.gms.internal.ads.zzbb
    public final long zzt() {
        zzat();
        if (!zzx()) {
            zzbf zzbfVarZzq = zzq();
            if (zzbfVarZzq.zzg()) {
                return -9223372036854775807L;
            }
            return zzfk.zzp(zzbfVarZzq.zzb(zzs(), this.zza, 0L).zzm);
        }
        zzml zzmlVar = this.zzaa;
        zzwt zzwtVar = zzmlVar.zzb;
        zzbf zzbfVar = zzmlVar.zza;
        Object obj = zzwtVar.zza;
        zzbd zzbdVar = this.zzp;
        zzbfVar.zzo(obj, zzbdVar);
        return zzfk.zzp(zzbdVar.zzh(zzwtVar.zzb, zzwtVar.zzc));
    }

    @Override // com.google.android.gms.internal.ads.zzbb
    public final long zzu() {
        zzat();
        return zzfk.zzp(zzai(this.zzaa));
    }

    @Override // com.google.android.gms.internal.ads.zzbb
    public final long zzv() {
        zzat();
        if (zzx()) {
            zzml zzmlVar = this.zzaa;
            return zzmlVar.zzk.equals(zzmlVar.zzb) ? zzfk.zzp(this.zzaa.zzq) : zzt();
        }
        zzat();
        if (this.zzaa.zza.zzg()) {
            return this.zzac;
        }
        zzml zzmlVar2 = this.zzaa;
        long j = 0;
        if (zzmlVar2.zzk.zzd != zzmlVar2.zzb.zzd) {
            return zzfk.zzp(zzmlVar2.zza.zzb(zzs(), this.zza, 0L).zzm);
        }
        long j2 = zzmlVar2.zzq;
        if (this.zzaa.zzk.zzb()) {
            zzml zzmlVar3 = this.zzaa;
            zzmlVar3.zza.zzo(zzmlVar3.zzk.zza, this.zzp).zzc(this.zzaa.zzk.zzb);
        } else {
            j = j2;
        }
        zzml zzmlVar4 = this.zzaa;
        zzao(zzmlVar4.zza, zzmlVar4.zzk, j);
        return zzfk.zzp(j);
    }

    @Override // com.google.android.gms.internal.ads.zzbb
    public final long zzw() {
        zzat();
        return zzfk.zzp(this.zzaa.zzr);
    }

    @Override // com.google.android.gms.internal.ads.zzbb
    public final boolean zzx() {
        zzat();
        return this.zzaa.zzb.zzb();
    }

    @Override // com.google.android.gms.internal.ads.zzbb
    public final int zzy() {
        zzat();
        if (zzx()) {
            return this.zzaa.zzb.zzb;
        }
        return -1;
    }

    @Override // com.google.android.gms.internal.ads.zzbb
    public final int zzz() {
        zzat();
        if (zzx()) {
            return this.zzaa.zzb.zzc;
        }
        return -1;
    }

    @Override // com.google.android.gms.internal.ads.zzbb
    public final void zze(zzaz zzazVar) {
        zzazVar.getClass();
        this.zzn.zzb(zzazVar);
    }
}
