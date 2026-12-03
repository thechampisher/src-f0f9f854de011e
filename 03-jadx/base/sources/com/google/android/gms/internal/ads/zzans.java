package com.google.android.gms.internal.ads;

import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.text.SpannableStringBuilder;
import android.text.style.AbsoluteSizeSpan;
import android.text.style.BackgroundColorSpan;
import android.text.style.ForegroundColorSpan;
import android.text.style.RelativeSizeSpan;
import android.text.style.StrikethroughSpan;
import android.text.style.StyleSpan;
import android.text.style.TypefaceSpan;
import android.text.style.UnderlineSpan;
import android.util.Base64;
import android.util.Pair;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import java.util.TreeSet;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzans {
    public final String zza;
    public final String zzb;
    public final boolean zzc;
    public final long zzd;
    public final long zze;
    public final zzany zzf;
    public final String zzg;
    public final String zzh;
    public final zzans zzi;
    private final String[] zzj;
    private final HashMap zzk;
    private final HashMap zzl;
    private List zzm;

    public static zzans zza(String str) {
        return new zzans(null, str.replaceAll("\r\n", "\n").replaceAll(" *\n *", "\n").replaceAll("\n", " ").replaceAll("[ \t\\x0B\f\r]+", " "), -9223372036854775807L, -9223372036854775807L, null, null, "", null, null);
    }

    public static zzans zzb(String str, long j, long j2, zzany zzanyVar, String[] strArr, String str2, String str3, zzans zzansVar) {
        return new zzans(str, null, j, j2, zzanyVar, strArr, str2, str3, zzansVar);
    }

    private final void zzi(TreeSet treeSet, boolean z) {
        String str = this.zza;
        boolean zEquals = "p".equals(str);
        if (z || zEquals || ("div".equals(str) && this.zzh != null)) {
            long j = this.zzd;
            if (j != -9223372036854775807L) {
                treeSet.add(Long.valueOf(j));
            }
            long j2 = this.zze;
            if (j2 != -9223372036854775807L) {
                treeSet.add(Long.valueOf(j2));
            }
        }
        if (this.zzm != null) {
            for (int i = 0; i < this.zzm.size(); i++) {
                zzans zzansVar = (zzans) this.zzm.get(i);
                boolean z2 = true;
                if (!z && !zEquals) {
                    z2 = false;
                }
                zzansVar.zzi(treeSet, z2);
            }
        }
    }

    private final void zzj(long j, String str, List list) {
        String str2;
        String str3 = this.zzg;
        boolean zEquals = "".equals(str3);
        boolean zZzc = zzc(j);
        if (true != zEquals) {
            str = str3;
        }
        if (zZzc && "div".equals(this.zza) && (str2 = this.zzh) != null) {
            list.add(new Pair(str, str2));
            return;
        }
        for (int i = 0; i < zzf(); i++) {
            zze(i).zzj(j, str, list);
        }
    }

    private final void zzk(long j, boolean z, String str, Map map) {
        HashMap map2 = this.zzk;
        map2.clear();
        HashMap map3 = this.zzl;
        map3.clear();
        String str2 = this.zza;
        if ("metadata".equals(str2)) {
            return;
        }
        String str3 = this.zzg;
        String str4 = true != "".equals(str3) ? str3 : str;
        if (this.zzc && z) {
            SpannableStringBuilder spannableStringBuilderZzl = zzl(str4, map);
            String str5 = this.zzb;
            str5.getClass();
            spannableStringBuilderZzl.append((CharSequence) str5);
            return;
        }
        if ("br".equals(str2) && z) {
            zzl(str4, map).append('\n');
            return;
        }
        if (zzc(j)) {
            for (Map.Entry entry : map.entrySet()) {
                String str6 = (String) entry.getKey();
                CharSequence charSequenceZzb = ((zzcw) entry.getValue()).zzb();
                charSequenceZzb.getClass();
                map2.put(str6, Integer.valueOf(charSequenceZzb.length()));
            }
            boolean zEquals = "p".equals(str2);
            for (int i = 0; i < zzf(); i++) {
                zze(i).zzk(j, z || zEquals, str4, map);
            }
            if (zEquals) {
                SpannableStringBuilder spannableStringBuilderZzl2 = zzl(str4, map);
                int length = spannableStringBuilderZzl2.length();
                do {
                    length--;
                    if (length < 0) {
                        break;
                    }
                } while (spannableStringBuilderZzl2.charAt(length) == ' ');
                if (length >= 0 && spannableStringBuilderZzl2.charAt(length) != '\n') {
                    spannableStringBuilderZzl2.append('\n');
                }
            }
            for (Map.Entry entry2 : map.entrySet()) {
                String str7 = (String) entry2.getKey();
                CharSequence charSequenceZzb2 = ((zzcw) entry2.getValue()).zzb();
                charSequenceZzb2.getClass();
                map3.put(str7, Integer.valueOf(charSequenceZzb2.length()));
            }
        }
    }

    private static SpannableStringBuilder zzl(String str, Map map) {
        if (!map.containsKey(str)) {
            zzcw zzcwVar = new zzcw();
            zzcwVar.zza(new SpannableStringBuilder());
            map.put(str, zzcwVar);
        }
        CharSequence charSequenceZzb = ((zzcw) map.get(str)).zzb();
        charSequenceZzb.getClass();
        return (SpannableStringBuilder) charSequenceZzb;
    }

    private final void zzm(long j, Map map, Map map2, String str, Map map3) {
        zzans zzansVar;
        zzany zzanyVarZza;
        int i;
        boolean z;
        int i2;
        Map map4 = map;
        if (zzc(j)) {
            String str2 = this.zzg;
            String str3 = true != "".equals(str2) ? str2 : str;
            Iterator it = this.zzl.entrySet().iterator();
            while (it.hasNext()) {
                Map.Entry entry = (Map.Entry) it.next();
                String str4 = (String) entry.getKey();
                HashMap map5 = this.zzk;
                int iIntValue = map5.containsKey(str4) ? ((Integer) map5.get(str4)).intValue() : 0;
                int iIntValue2 = ((Integer) entry.getValue()).intValue();
                if (iIntValue != iIntValue2) {
                    zzcw zzcwVar = (zzcw) map3.get(str4);
                    zzcwVar.getClass();
                    zzanw zzanwVar = (zzanw) map2.get(str3);
                    zzanwVar.getClass();
                    int i3 = zzanwVar.zzj;
                    zzany zzanyVarZza2 = zzanx.zza(this.zzf, this.zzj, map4);
                    SpannableStringBuilder spannableStringBuilder = (SpannableStringBuilder) zzcwVar.zzb();
                    if (spannableStringBuilder == null) {
                        spannableStringBuilder = new SpannableStringBuilder();
                        zzcwVar.zza(spannableStringBuilder);
                    }
                    if (zzanyVarZza2 != null) {
                        zzans zzansVar2 = this.zzi;
                        if (zzanyVarZza2.zza() != -1) {
                            spannableStringBuilder.setSpan(new StyleSpan(zzanyVarZza2.zza()), iIntValue, iIntValue2, 33);
                        }
                        if (zzanyVarZza2.zzb()) {
                            spannableStringBuilder.setSpan(new StrikethroughSpan(), iIntValue, iIntValue2, 33);
                        }
                        if (zzanyVarZza2.zzd()) {
                            spannableStringBuilder.setSpan(new UnderlineSpan(), iIntValue, iIntValue2, 33);
                        }
                        if (zzanyVarZza2.zzl()) {
                            zzdd.zza(spannableStringBuilder, new ForegroundColorSpan(zzanyVarZza2.zzj()), iIntValue, iIntValue2, 33);
                        }
                        if (zzanyVarZza2.zzo()) {
                            zzdd.zza(spannableStringBuilder, new BackgroundColorSpan(zzanyVarZza2.zzm()), iIntValue, iIntValue2, 33);
                        }
                        if (zzanyVarZza2.zzh() != null) {
                            zzdd.zza(spannableStringBuilder, new TypefaceSpan(zzanyVarZza2.zzh()), iIntValue, iIntValue2, 33);
                        }
                        if (zzanyVarZza2.zzE() != null) {
                            zzanr zzanrVarZzE = zzanyVarZza2.zzE();
                            zzanrVarZzE.getClass();
                            int i4 = zzanrVarZzE.zza;
                            if (i4 == -1) {
                                i4 = (i3 == 2 || i3 == 1) ? 3 : 1;
                                i2 = 1;
                            } else {
                                i2 = zzanrVarZzE.zzb;
                            }
                            int i5 = zzanrVarZzE.zzc;
                            if (i5 == -2) {
                                i5 = 1;
                            }
                            zzdd.zza(spannableStringBuilder, new zzde(i4, i2, i5), iIntValue, iIntValue2, 33);
                        }
                        int iZzv = zzanyVarZza2.zzv();
                        if (iZzv == 2) {
                            while (true) {
                                if (zzansVar2 == null) {
                                    zzansVar2 = null;
                                    break;
                                }
                                zzany zzanyVarZza3 = zzanx.zza(zzansVar2.zzf, zzansVar2.zzj, map4);
                                if (zzanyVarZza3 != null && zzanyVarZza3.zzv() == 1) {
                                    break;
                                } else {
                                    zzansVar2 = zzansVar2.zzi;
                                }
                            }
                            if (zzansVar2 != null) {
                                ArrayDeque arrayDeque = new ArrayDeque();
                                arrayDeque.push(zzansVar2);
                                while (true) {
                                    if (arrayDeque.isEmpty()) {
                                        zzansVar = null;
                                        break;
                                    }
                                    zzans zzansVar3 = (zzans) arrayDeque.pop();
                                    zzany zzanyVarZza4 = zzanx.zza(zzansVar3.zzf, zzansVar3.zzj, map4);
                                    if (zzanyVarZza4 != null && zzanyVarZza4.zzv() == 3) {
                                        zzansVar = zzansVar3;
                                        break;
                                    }
                                    for (int iZzf = zzansVar3.zzf() - 1; iZzf >= 0; iZzf--) {
                                        arrayDeque.push(zzansVar3.zze(iZzf));
                                    }
                                }
                                if (zzansVar != null) {
                                    if (zzansVar.zzf() != 1 || zzansVar.zze(0).zzb == null) {
                                        zzef.zzb("TtmlRenderUtil", "Skipping rubyText node without exactly one text child.");
                                    } else {
                                        String str5 = zzansVar.zze(0).zzb;
                                        String str6 = zzfk.zza;
                                        zzany zzanyVarZza5 = zzanx.zza(zzansVar.zzf, zzansVar.zzj, map4);
                                        int iZzx = zzanyVarZza5 != null ? zzanyVarZza5.zzx() : -1;
                                        if (iZzx == -1 && (zzanyVarZza = zzanx.zza(zzansVar2.zzf, zzansVar2.zzj, map4)) != null) {
                                            iZzx = zzanyVarZza.zzx();
                                        }
                                        spannableStringBuilder.setSpan(new zzdc(str5, iZzx), iIntValue, iIntValue2, 33);
                                    }
                                }
                            }
                        } else if (iZzv == 3 || iZzv == 4) {
                            spannableStringBuilder.setSpan(new zzanq(), iIntValue, iIntValue2, 33);
                        }
                        if (zzanyVarZza2.zzC()) {
                            i = 33;
                            zzdd.zza(spannableStringBuilder, new zzdb(), iIntValue, iIntValue2, 33);
                        } else {
                            i = 33;
                        }
                        int iZzI = zzanyVarZza2.zzI();
                        if (iZzI != 1) {
                            if (iZzI == 2) {
                                zzdd.zza(spannableStringBuilder, new RelativeSizeSpan(zzanyVarZza2.zzJ()), iIntValue, iIntValue2, i);
                            } else if (iZzI == 3) {
                                zzdd.zzb(spannableStringBuilder, zzanyVarZza2.zzJ() / 100.0f, iIntValue, iIntValue2, i);
                            }
                            z = true;
                        } else {
                            z = true;
                            zzdd.zza(spannableStringBuilder, new AbsoluteSizeSpan((int) zzanyVarZza2.zzJ(), true), iIntValue, iIntValue2, i);
                        }
                        if ("p".equals(this.zza)) {
                            if (zzanyVarZza2.zzq() != Float.MAX_VALUE) {
                                zzcwVar.zzp((zzanyVarZza2.zzq() * (-90.0f)) / 100.0f);
                            }
                            if (zzanyVarZza2.zzy() != null) {
                                zzcwVar.zzd(zzanyVarZza2.zzy());
                            }
                            if (zzanyVarZza2.zzA() != null) {
                                zzcwVar.zze(zzanyVarZza2.zzA());
                            }
                        }
                        it = it;
                    }
                }
            }
            int i6 = 0;
            while (i6 < zzf()) {
                zze(i6).zzm(j, map4, map2, str3, map3);
                i6++;
                map4 = map;
            }
        }
    }

    public final boolean zzc(long j) {
        long j2 = this.zzd;
        if (j2 == -9223372036854775807L) {
            if (this.zze == -9223372036854775807L) {
                return true;
            }
            j2 = -9223372036854775807L;
        }
        if (j2 <= j && this.zze == -9223372036854775807L) {
            return true;
        }
        if (j2 != -9223372036854775807L || j >= this.zze) {
            return j2 <= j && j < this.zze;
        }
        return true;
    }

    public final void zzd(zzans zzansVar) {
        if (this.zzm == null) {
            this.zzm = new ArrayList();
        }
        this.zzm.add(zzansVar);
    }

    public final zzans zze(int i) {
        List list = this.zzm;
        if (list != null) {
            return (zzans) list.get(i);
        }
        throw new IndexOutOfBoundsException();
    }

    public final int zzf() {
        List list = this.zzm;
        if (list == null) {
            return 0;
        }
        return list.size();
    }

    public final long[] zzg() {
        TreeSet treeSet = new TreeSet();
        int i = 0;
        zzi(treeSet, false);
        long[] jArr = new long[treeSet.size()];
        Iterator it = treeSet.iterator();
        while (it.hasNext()) {
            jArr[i] = ((Long) it.next()).longValue();
            i++;
        }
        return jArr;
    }

    public final List zzh(long j, Map map, Map map2, Map map3) {
        List arrayList = new ArrayList();
        String str = this.zzg;
        zzj(j, str, arrayList);
        TreeMap treeMap = new TreeMap();
        zzk(j, false, str, treeMap);
        zzm(j, map, map2, str, treeMap);
        ArrayList arrayList2 = new ArrayList();
        int size = arrayList.size();
        for (int i = 0; i < size; i++) {
            Pair pair = (Pair) arrayList.get(i);
            String str2 = (String) map3.get(pair.second);
            if (str2 != null) {
                byte[] bArrDecode = Base64.decode(str2, 0);
                Bitmap bitmapDecodeByteArray = BitmapFactory.decodeByteArray(bArrDecode, 0, bArrDecode.length);
                zzanw zzanwVar = (zzanw) map2.get(pair.first);
                zzanwVar.getClass();
                zzcw zzcwVar = new zzcw();
                zzcwVar.zzc(bitmapDecodeByteArray);
                zzcwVar.zzi(zzanwVar.zzb);
                zzcwVar.zzj(0);
                zzcwVar.zzf(zzanwVar.zzc, 0);
                zzcwVar.zzg(zzanwVar.zze);
                zzcwVar.zzm(zzanwVar.zzf);
                zzcwVar.zzn(zzanwVar.zzg);
                zzcwVar.zzo(zzanwVar.zzj);
                arrayList2.add(zzcwVar.zzr());
            }
        }
        for (Map.Entry entry : treeMap.entrySet()) {
            zzanw zzanwVar2 = (zzanw) map2.get(entry.getKey());
            zzanwVar2.getClass();
            zzcw zzcwVar2 = (zzcw) entry.getValue();
            CharSequence charSequenceZzb = zzcwVar2.zzb();
            charSequenceZzb.getClass();
            SpannableStringBuilder spannableStringBuilder = (SpannableStringBuilder) charSequenceZzb;
            for (zzanq zzanqVar : (zzanq[]) spannableStringBuilder.getSpans(0, spannableStringBuilder.length(), zzanq.class)) {
                spannableStringBuilder.replace(spannableStringBuilder.getSpanStart(zzanqVar), spannableStringBuilder.getSpanEnd(zzanqVar), (CharSequence) "");
            }
            int i2 = 0;
            while (i2 < spannableStringBuilder.length()) {
                int i3 = i2 + 1;
                if (spannableStringBuilder.charAt(i2) == ' ') {
                    int i4 = i3;
                    while (i4 < spannableStringBuilder.length() && spannableStringBuilder.charAt(i4) == ' ') {
                        i4++;
                    }
                    int i5 = i4 - i3;
                    if (i5 > 0) {
                        spannableStringBuilder.delete(i2, i5 + i2);
                    }
                }
                i2 = i3;
            }
            if (spannableStringBuilder.length() > 0 && spannableStringBuilder.charAt(0) == ' ') {
                spannableStringBuilder.delete(0, 1);
            }
            int i6 = 0;
            while (i6 < spannableStringBuilder.length() - 1) {
                int i7 = i6 + 1;
                if (spannableStringBuilder.charAt(i6) == '\n' && spannableStringBuilder.charAt(i7) == ' ') {
                    spannableStringBuilder.delete(i7, i6 + 2);
                }
                i6 = i7;
            }
            if (spannableStringBuilder.length() > 0 && spannableStringBuilder.charAt(spannableStringBuilder.length() - 1) == ' ') {
                spannableStringBuilder.delete(spannableStringBuilder.length() - 1, spannableStringBuilder.length());
            }
            int i8 = 0;
            while (i8 < spannableStringBuilder.length() - 1) {
                int i9 = i8 + 1;
                if (spannableStringBuilder.charAt(i8) == ' ' && spannableStringBuilder.charAt(i9) == '\n') {
                    spannableStringBuilder.delete(i8, i9);
                }
                i8 = i9;
            }
            if (spannableStringBuilder.length() > 0 && spannableStringBuilder.charAt(spannableStringBuilder.length() - 1) == '\n') {
                spannableStringBuilder.delete(spannableStringBuilder.length() - 1, spannableStringBuilder.length());
            }
            zzcwVar2.zzf(zzanwVar2.zzc, zzanwVar2.zzd);
            zzcwVar2.zzg(zzanwVar2.zze);
            zzcwVar2.zzi(zzanwVar2.zzb);
            zzcwVar2.zzm(zzanwVar2.zzf);
            zzcwVar2.zzl(zzanwVar2.zzi, zzanwVar2.zzh);
            zzcwVar2.zzo(zzanwVar2.zzj);
            arrayList2.add(zzcwVar2.zzr());
        }
        return arrayList2;
    }

    private zzans(String str, String str2, long j, long j2, zzany zzanyVar, String[] strArr, String str3, String str4, zzans zzansVar) {
        this.zza = str;
        this.zzb = str2;
        this.zzh = str4;
        this.zzf = zzanyVar;
        this.zzj = strArr;
        this.zzc = str2 != null;
        this.zzd = j;
        this.zze = j2;
        str3.getClass();
        this.zzg = str3;
        this.zzi = zzansVar;
        this.zzk = new HashMap();
        this.zzl = new HashMap();
    }
}
