package com.google.android.gms.internal.ads;

import android.content.Context;
import android.graphics.Point;
import android.os.Build;
import android.text.TextUtils;
import android.util.Pair;
import android.view.accessibility.CaptioningManager;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.RandomAccess;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzaaj extends zzaap implements zzmu {
    public static final /* synthetic */ int zzb = 0;
    private static final zzgxg zzc = zzgxg.zzc(zzzp.zza);
    public final Context zza;
    private final Object zzd;
    private zzzu zze;
    private Thread zzf;
    private zzzy zzg;
    private zzd zzh;
    private Boolean zzi;
    private final zzzc zzj;

    public zzaaj(Context context) {
        zzzc zzzcVar = new zzzc();
        zzzu zzzuVar = zzzu.zzJ;
        this.zzd = new Object();
        byte[] bArr = null;
        this.zza = context != null ? context.getApplicationContext() : null;
        this.zzj = zzzcVar;
        if (zzzuVar instanceof zzzu) {
            this.zze = zzzuVar;
        } else {
            zzzt zzztVar = new zzzt(zzzuVar, bArr);
            zzztVar.zzx((zzbl) zzzuVar);
            this.zze = new zzzu(zzztVar, bArr);
        }
        this.zzh = zzd.zza;
        if (this.zze.zzU && context == null) {
            zzef.zzc("DefaultTrackSelector", "Audio channel count constraints cannot be applied without reference to Context. Build the track selector instance with one of the non-deprecated constructors that take a Context argument.");
        }
    }

    protected static String zzi(String str) {
        if (TextUtils.isEmpty(str) || TextUtils.equals(str, "und")) {
            return null;
        }
        return str;
    }

    protected static int zzj(zzv zzvVar, String str, boolean z) {
        if (!TextUtils.isEmpty(str) && str.equals(zzvVar.zzd)) {
            return 4;
        }
        String strZzi = zzi(str);
        String strZzi2 = zzi(zzvVar.zzd);
        if (strZzi2 == null || strZzi == null) {
            return (z && strZzi2 == null) ? 1 : 0;
        }
        if (strZzi2.startsWith(strZzi) || strZzi.startsWith(strZzi2)) {
            return 3;
        }
        String str2 = zzfk.zza;
        return strZzi2.split("-", 2)[0].equals(strZzi.split("-", 2)[0]) ? 2 : 0;
    }

    static /* synthetic */ int zzm(int i, int i2) {
        if (i == 0 || i != i2) {
            return Integer.bitCount(i & i2);
        }
        return Integer.MAX_VALUE;
    }

    static /* synthetic */ int zzn(zzv zzvVar, zzgvm zzgvmVar) {
        for (int i = 0; i < zzgvmVar.size(); i++) {
            int i2 = 0;
            while (true) {
                List list = zzvVar.zzc;
                if (i2 < list.size()) {
                    if (((zzx) list.get(i2)).zzb.equals(zzgvmVar.get(i))) {
                        return i;
                    }
                    i2++;
                }
            }
        }
        return Integer.MAX_VALUE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: zzu, reason: merged with bridge method [inline-methods] */
    public final void zzl() {
        boolean z;
        zzzy zzzyVar;
        synchronized (this.zzd) {
            z = false;
            if (this.zze.zzU && Build.VERSION.SDK_INT >= 32 && (zzzyVar = this.zzg) != null && zzzyVar.zza()) {
                z = true;
            }
        }
        if (z) {
            zzs();
        }
    }

    private static void zzv(zzyw zzywVar, zzbl zzblVar, Map map) {
        for (int i = 0; i < zzywVar.zzb; i++) {
            if (((zzbh) zzblVar.zzH.get(zzywVar.zza(i))) != null) {
                throw null;
            }
        }
    }

    private static final Pair zzw(int i, zzaao zzaaoVar, int[][][] iArr, zzaaa zzaaaVar, Comparator comparator) {
        RandomAccess randomAccessZzj;
        ArrayList arrayList = new ArrayList();
        for (int i2 = 0; i2 < 2; i2++) {
            if (i == zzaaoVar.zza(i2)) {
                zzyw zzywVarZzb = zzaaoVar.zzb(i2);
                for (int i3 = 0; i3 < zzywVarZzb.zzb; i3++) {
                    zzbg zzbgVarZza = zzywVarZzb.zza(i3);
                    List listZza = zzaaaVar.zza(i2, zzbgVarZza, iArr[i2][i3]);
                    int i4 = zzbgVarZza.zza;
                    boolean[] zArr = new boolean[i4];
                    int i5 = 0;
                    while (i5 < i4) {
                        int i6 = i5 + 1;
                        zzaab zzaabVar = (zzaab) listZza.get(i5);
                        int iZza = zzaabVar.zza();
                        if (!zArr[i5] && iZza != 0) {
                            if (iZza == 1) {
                                randomAccessZzj = zzgvm.zzj(zzaabVar);
                            } else {
                                ArrayList arrayList2 = new ArrayList();
                                arrayList2.add(zzaabVar);
                                for (int i7 = i6; i7 < i4; i7++) {
                                    zzaab zzaabVar2 = (zzaab) listZza.get(i7);
                                    if (zzaabVar2.zza() == 2 && zzaabVar.zzc(zzaabVar2)) {
                                        arrayList2.add(zzaabVar2);
                                        zArr[i7] = true;
                                    }
                                }
                                randomAccessZzj = arrayList2;
                            }
                            arrayList.add(randomAccessZzj);
                        }
                        i5 = i6;
                    }
                }
            }
        }
        if (arrayList.isEmpty()) {
            return null;
        }
        List list = (List) Collections.max(arrayList, comparator);
        int[] iArr2 = new int[list.size()];
        for (int i8 = 0; i8 < list.size(); i8++) {
            iArr2[i8] = ((zzaab) list.get(i8)).zzc;
        }
        zzaab zzaabVar3 = (zzaab) list.get(0);
        return Pair.create(new zzaak(zzaabVar3.zzb, iArr2, 0), Integer.valueOf(zzaabVar3.zza));
    }

    @Override // com.google.android.gms.internal.ads.zzmu
    public final void zza(zzmt zzmtVar) {
        synchronized (this.zzd) {
            boolean z = this.zze.zzY;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzaas
    public final void zzb() {
        zzzy zzzyVar;
        synchronized (this.zzd) {
            Thread thread = this.zzf;
            if (thread != null) {
                zzgsj.zzj(thread == Thread.currentThread(), "DefaultTrackSelector is accessed on the wrong thread.");
            }
        }
        if (Build.VERSION.SDK_INT >= 32 && (zzzyVar = this.zzg) != null) {
            zzzyVar.zze();
            this.zzg = null;
        }
        super.zzb();
    }

    public final zzzu zzc() {
        zzzu zzzuVar;
        synchronized (this.zzd) {
            zzzuVar = this.zze;
        }
        return zzzuVar;
    }

    @Override // com.google.android.gms.internal.ads.zzaas
    public final boolean zzd() {
        return true;
    }

    @Override // com.google.android.gms.internal.ads.zzaas
    public final void zze(zzd zzdVar) {
        if (this.zzh.equals(zzdVar)) {
            return;
        }
        this.zzh = zzdVar;
        zzl();
    }

    public final void zzf(zzzt zzztVar) {
        boolean zEquals;
        zzzu zzzuVar = new zzzu(zzztVar, null);
        synchronized (this.zzd) {
            zEquals = this.zze.equals(zzzuVar);
            this.zze = zzzuVar;
        }
        if (zEquals) {
            return;
        }
        if (zzzuVar.zzU && this.zza == null) {
            zzef.zzc("DefaultTrackSelector", "Audio channel count constraints cannot be applied without reference to Context. Build the track selector instance with one of the non-deprecated constructors that take a Context argument.");
        }
        zzs();
    }

    @Override // com.google.android.gms.internal.ads.zzaas
    public final zzmu zzg() {
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzaap
    protected final Pair zzh(zzaao zzaaoVar, int[][][] iArr, final int[] iArr2, zzwt zzwtVar, zzbf zzbfVar) throws zzjd {
        final zzzu zzzuVar;
        int i;
        final boolean z;
        final String languageTag;
        int[] iArr3;
        int length;
        Context context;
        CaptioningManager captioningManager;
        Locale locale;
        Context context2;
        Context context3;
        synchronized (this.zzd) {
            this.zzf = Thread.currentThread();
            zzzuVar = this.zze;
        }
        if (this.zzi == null && (context3 = this.zza) != null) {
            this.zzi = Boolean.valueOf(zzfk.zzM(context3));
        }
        if (zzzuVar.zzU && Build.VERSION.SDK_INT >= 32 && this.zzg == null) {
            this.zzg = new zzzy(this.zza, this, this.zzi);
        }
        int i2 = 2;
        zzaak[] zzaakVarArr = new zzaak[2];
        int i3 = 0;
        int i4 = 0;
        while (true) {
            i = 1;
            if (i4 >= 2) {
                z = false;
                break;
            }
            if (zzaaoVar.zza(i4) == 2 && zzaaoVar.zzb(i4).zzb > 0) {
                z = true;
                break;
            }
            i4++;
        }
        Pair pairZzw = zzw(1, zzaaoVar, iArr, new zzaaa() { // from class: com.google.android.gms.internal.ads.zzzl
            @Override // com.google.android.gms.internal.ads.zzaaa
            public final /* synthetic */ List zza(int i5, zzbg zzbgVar, int[] iArr4) {
                final zzaaj zzaajVar = this.zza;
                final zzzu zzzuVar2 = zzzuVar;
                zzgsk zzgskVar = new zzgsk() { // from class: com.google.android.gms.internal.ads.zzzo
                    @Override // com.google.android.gms.internal.ads.zzgsk
                    public final /* synthetic */ boolean zza(Object obj) {
                        return zzaajVar.zzk(zzzuVar2, (zzv) obj);
                    }
                };
                int i6 = iArr2[i5];
                int i7 = zzgvm.zzd;
                zzgvj zzgvjVar = new zzgvj();
                for (int i8 = 0; i8 < zzbgVar.zza; i8++) {
                    zzgvjVar.zzf(new zzzg(i5, zzbgVar, i8, zzzuVar2, iArr4[i8], z, zzgskVar, i6));
                }
                return zzgvjVar.zzi();
            }
        }, zzzh.zza);
        if (pairZzw != null) {
            zzaakVarArr[((Integer) pairZzw.second).intValue()] = (zzaak) pairZzw.first;
        }
        final String str = pairZzw == null ? null : ((zzaak) pairZzw.first).zza.zza(((zzaak) pairZzw.first).zzb[0]).zzd;
        int i5 = zzzuVar.zzw.zzb;
        final Point pointZzO = (!zzzuVar.zzk || (context2 = this.zza) == null) ? null : zzfk.zzO(context2);
        Pair pairZzw2 = zzw(2, zzaaoVar, iArr, new zzaaa() { // from class: com.google.android.gms.internal.ads.zzzq
            /* JADX WARN: Code duplicated, block: B:29:0x004d  */
            @Override // com.google.android.gms.internal.ads.zzaaa
            public final /* synthetic */ List zza(int i6, zzbg zzbgVar, int[] iArr4) {
                int i7;
                int i8;
                int i9;
                int i10;
                int i11;
                int i12;
                Point point;
                zzbg zzbgVar2 = zzbgVar;
                int i13 = zzaaj.zzb;
                Point point2 = pointZzO;
                int i14 = iArr2[i6];
                zzzu zzzuVar2 = zzzuVar;
                int i15 = point2 != null ? point2.x : zzzuVar2.zzi;
                int i16 = point2 != null ? point2.y : zzzuVar2.zzj;
                boolean z2 = zzzuVar2.zzl;
                if (i15 == Integer.MAX_VALUE) {
                    i7 = -1;
                    i8 = Integer.MAX_VALUE;
                } else if (i16 == Integer.MAX_VALUE) {
                    i8 = Integer.MAX_VALUE;
                    i7 = -1;
                } else {
                    int i17 = Integer.MAX_VALUE;
                    for (int i18 = 0; i18 < zzbgVar2.zza; i18++) {
                        zzv zzvVarZza = zzbgVar2.zza(i18);
                        int i19 = zzvVarZza.zzv;
                        if (i19 > 0 && (i10 = zzvVarZza.zzw) > 0) {
                            if (!z2) {
                                i11 = i16;
                                i12 = i15;
                            } else if ((i19 > i10) != (i15 > i16)) {
                                i12 = i16;
                                i11 = i15;
                            } else {
                                i11 = i16;
                                i12 = i15;
                            }
                            int i20 = i19 * i11;
                            int i21 = i10 * i12;
                            if (i20 >= i21) {
                                String str2 = zzfk.zza;
                                point = new Point(i12, ((i21 + i19) - 1) / i19);
                            } else {
                                String str3 = zzfk.zza;
                                point = new Point(((i20 + i10) - 1) / i10, i11);
                            }
                            int i22 = i19 * i10;
                            if (i19 >= ((int) (point.x * 0.98f)) && i10 >= ((int) (point.y * 0.98f)) && i22 < i17) {
                                i17 = i22;
                            }
                        }
                    }
                    i7 = -1;
                    i8 = i17;
                }
                int i23 = zzgvm.zzd;
                zzgvj zzgvjVar = new zzgvj();
                int i24 = 0;
                while (i24 < zzbgVar2.zza) {
                    int iZzc = zzbgVar2.zza(i24).zzc();
                    if (i8 != Integer.MAX_VALUE) {
                        i9 = i7;
                        boolean z3 = iZzc != i9 && iZzc <= i8;
                        zzgvjVar.zzf(new zzaai(i6, zzbgVar2, i24, zzzuVar2, iArr4[i24], str, i14, z3));
                        i24++;
                        zzbgVar2 = zzbgVar;
                        i7 = i9;
                    } else {
                        i9 = i7;
                    }
                    zzgvjVar.zzf(new zzaai(i6, zzbgVar2, i24, zzzuVar2, iArr4[i24], str, i14, z3));
                    i24++;
                    zzbgVar2 = zzbgVar;
                    i7 = i9;
                }
                return zzgvjVar.zzi();
            }
        }, zzzk.zza);
        boolean z2 = zzzuVar.zzE;
        int i6 = 4;
        Pair pairZzw3 = pairZzw2 == null ? zzw(4, zzaaoVar, iArr, new zzaaa() { // from class: com.google.android.gms.internal.ads.zzzn
            @Override // com.google.android.gms.internal.ads.zzaaa
            public final /* synthetic */ List zza(int i7, zzbg zzbgVar, int[] iArr4) {
                int i8 = zzaaj.zzb;
                int i9 = zzgvm.zzd;
                zzgvj zzgvjVar = new zzgvj();
                for (int i10 = 0; i10 < zzbgVar.zza; i10++) {
                    zzgvjVar.zzf(new zzzr(i7, zzbgVar, i10, zzzuVar, iArr4[i10]));
                }
                return zzgvjVar.zzi();
            }
        }, zzzi.zza) : null;
        if (pairZzw3 != null) {
            zzaakVarArr[((Integer) pairZzw3.second).intValue()] = (zzaak) pairZzw3.first;
        } else if (pairZzw2 != null) {
            zzaakVarArr[((Integer) pairZzw2.second).intValue()] = (zzaak) pairZzw2.first;
        }
        if (!zzzuVar.zzB || (context = this.zza) == null || (captioningManager = (CaptioningManager) context.getSystemService("captioning")) == null || !captioningManager.isEnabled() || (locale = captioningManager.getLocale()) == null) {
            languageTag = null;
        } else {
            String str2 = zzfk.zza;
            languageTag = locale.toLanguageTag();
        }
        int i7 = 3;
        Pair pairZzw4 = zzw(3, zzaaoVar, iArr, new zzaaa() { // from class: com.google.android.gms.internal.ads.zzzm
            @Override // com.google.android.gms.internal.ads.zzaaa
            public final /* synthetic */ List zza(int i8, zzbg zzbgVar, int[] iArr4) {
                int i9 = zzaaj.zzb;
                int i10 = zzgvm.zzd;
                zzgvj zzgvjVar = new zzgvj();
                for (int i11 = 0; i11 < zzbgVar.zza; i11++) {
                    zzgvjVar.zzf(new zzzz(i8, zzbgVar, i11, zzzuVar, iArr4[i11], str, languageTag));
                }
                return zzgvjVar.zzi();
            }
        }, zzzj.zza);
        if (pairZzw4 != null) {
            zzaakVarArr[((Integer) pairZzw4.second).intValue()] = (zzaak) pairZzw4.first;
        }
        int i8 = 0;
        while (i8 < i2) {
            int iZza = zzaaoVar.zza(i8);
            if (iZza != i2 && iZza != i && iZza != i7 && iZza != i6) {
                zzyw zzywVarZzb = zzaaoVar.zzb(i8);
                int[][] iArr4 = iArr[i8];
                int i9 = i3;
                int i10 = i9;
                zzbg zzbgVar = null;
                zzzs zzzsVar = null;
                while (i9 < zzywVarZzb.zzb) {
                    zzbg zzbgVarZza = zzywVarZzb.zza(i9);
                    int[] iArr5 = iArr4[i9];
                    zzzs zzzsVar2 = zzzsVar;
                    for (int i11 = i3; i11 < zzbgVarZza.zza; i11++) {
                        if (zzmv.zzac(iArr5[i11], zzzuVar.zzV)) {
                            zzzs zzzsVar3 = new zzzs(zzbgVarZza.zza(i11), iArr5[i11]);
                            if (zzzsVar2 == null || zzzsVar3.compareTo(zzzsVar2) > 0) {
                                zzbgVar = zzbgVarZza;
                                zzzsVar2 = zzzsVar3;
                                i10 = i11;
                            }
                        }
                    }
                    i9++;
                    zzzsVar = zzzsVar2;
                    i3 = 0;
                }
                zzaakVarArr[i8] = zzbgVar == null ? null : new zzaak(zzbgVar, new int[]{i10}, 0);
            }
            i8++;
            i2 = 2;
            i3 = 0;
            i7 = 3;
            i = 1;
            i6 = 4;
        }
        HashMap map = new HashMap();
        int i12 = 2;
        for (int i13 = 0; i13 < 2; i13++) {
            zzv(zzaaoVar.zzb(i13), zzzuVar, map);
        }
        zzv(zzaaoVar.zze(), zzzuVar, map);
        for (int i14 = 0; i14 < 2; i14++) {
            if (((zzbh) map.get(Integer.valueOf(zzaaoVar.zza(i14)))) != null) {
                throw null;
            }
        }
        int i15 = 0;
        while (i15 < i12) {
            zzyw zzywVarZzb2 = zzaaoVar.zzb(i15);
            if (zzzuVar.zzb(i15, zzywVarZzb2)) {
                if (zzzuVar.zzc(i15, zzywVarZzb2) != null) {
                    throw null;
                }
                zzaakVarArr[i15] = null;
            }
            i15++;
            i12 = 2;
        }
        int i16 = 0;
        while (i16 < i12) {
            int iZza2 = zzaaoVar.zza(i16);
            if (zzzuVar.zza(i16) || zzzuVar.zzI.contains(Integer.valueOf(iZza2))) {
                zzaakVarArr[i16] = null;
            }
            i16++;
            i12 = 2;
        }
        zzzc zzzcVar = this.zzj;
        zzabb zzabbVarZzt = zzt();
        zzgvm zzgvmVarZzd = zzzd.zzd(zzaakVarArr);
        int i17 = 2;
        zzaal[] zzaalVarArr = new zzaal[2];
        int i18 = 0;
        while (i18 < i17) {
            zzaak zzaakVar = zzaakVarArr[i18];
            if (zzaakVar != null && (length = (iArr3 = zzaakVar.zzb).length) != 0) {
                zzaalVarArr[i18] = length == 1 ? new zzaam(zzaakVar.zza, iArr3[0], 0, 0, null) : zzzcVar.zza(zzaakVar.zza, iArr3, 0, zzabbVarZzt, (zzgvm) zzgvmVarZzd.get(i18));
            }
            i18++;
            i17 = 2;
        }
        zzmw[] zzmwVarArr = new zzmw[i17];
        for (int i19 = 0; i19 < i17; i19++) {
            zzmwVarArr[i19] = (zzzuVar.zza(i19) || zzzuVar.zzI.contains(Integer.valueOf(zzaaoVar.zza(i19))) || (zzaaoVar.zza(i19) != -2 && zzaalVarArr[i19] == null)) ? null : zzmw.zza;
        }
        boolean z3 = zzzuVar.zzW;
        return Pair.create(zzmwVarArr, zzaalVarArr);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:31:0x004b  */
    /* JADX WARN: Code duplicated, block: B:33:0x004f  */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    final /* synthetic */ boolean zzk(zzzu zzzuVar, zzv zzvVar) {
        Boolean bool;
        int i;
        zzzy zzzyVar;
        zzzy zzzyVar2;
        if (!zzzuVar.zzU || (((bool = this.zzi) != null && bool.booleanValue()) || (i = zzvVar.zzG) == -1 || i <= 2)) {
            return true;
        }
        String str = zzvVar.zzo;
        if (str != null) {
            switch (str.hashCode()) {
                case -2123537834:
                    if (str.equals("audio/eac3-joc")) {
                        if (Build.VERSION.SDK_INT >= 32 || (zzzyVar2 = this.zzg) == null || !zzzyVar2.zza()) {
                            return true;
                        }
                    }
                    break;
                case 187078296:
                    if (str.equals("audio/ac3")) {
                        if (Build.VERSION.SDK_INT >= 32) {
                            break;
                        }
                        return true;
                    }
                    break;
                case 187078297:
                    if (str.equals("audio/ac4")) {
                        if (Build.VERSION.SDK_INT >= 32) {
                            break;
                        }
                        return true;
                    }
                    break;
                case 1504578661:
                    if (str.equals("audio/eac3")) {
                        if (Build.VERSION.SDK_INT >= 32) {
                            break;
                        }
                        return true;
                    }
                    break;
            }
        }
        return Build.VERSION.SDK_INT >= 32 && (zzzyVar = this.zzg) != null && zzzyVar.zza() && zzzyVar.zzb() && this.zzg.zzc() && this.zzg.zzd(this.zzh, zzvVar);
    }
}
