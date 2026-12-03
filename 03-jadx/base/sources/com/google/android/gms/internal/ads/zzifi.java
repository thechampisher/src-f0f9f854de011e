package com.google.android.gms.internal.ads;

import java.io.IOException;
import java.util.Iterator;
import java.util.List;
import java.util.RandomAccess;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzifi {
    public static final /* synthetic */ int zza = 0;
    private static final zzift zzb;

    static {
        int i = zzibm.zza;
        zzb = new zzifv();
    }

    static int zzA(int i, List list, boolean z) {
        int size = list.size();
        if (size == 0) {
            return 0;
        }
        return size * (zzici.zzF(i << 3) + 4);
    }

    static int zzB(List list) {
        return list.size() * 8;
    }

    static int zzC(int i, List list, boolean z) {
        int size = list.size();
        if (size == 0) {
            return 0;
        }
        return size * (zzici.zzF(i << 3) + 8);
    }

    static int zzD(int i, Object obj, zzifg zzifgVar) {
        int iZzF;
        int iZzaT;
        int iZzF2;
        int i2 = i << 3;
        if (obj instanceof zzidy) {
            iZzF = zzici.zzF(i2);
            iZzaT = ((zzidy) obj).zzb();
            iZzF2 = zzici.zzF(iZzaT);
        } else {
            iZzF = zzici.zzF(i2);
            iZzaT = ((zzibi) obj).zzaT(zzifgVar);
            iZzF2 = zzici.zzF(iZzaT);
        }
        return iZzF + iZzF2 + iZzaT;
    }

    @Deprecated
    static int zzE(int i, zzieo zzieoVar, zzifg zzifgVar) {
        int iZzF = zzici.zzF(i << 3);
        return iZzF + iZzF + ((zzibi) zzieoVar).zzaT(zzifgVar);
    }

    public static zzift zzF() {
        return zzb;
    }

    static boolean zzG(Object obj, Object obj2) {
        if (obj != obj2) {
            return obj != null && obj.equals(obj2);
        }
        return true;
    }

    static void zzH(zzico zzicoVar, Object obj, Object obj2) {
        if (((zzicz) obj2).zza.zza.isEmpty()) {
            return;
        }
        throw null;
    }

    static void zzI(zzift zziftVar, Object obj, Object obj2) {
        zzidd zziddVar = (zzidd) obj;
        zzifu zzifuVarZzc = zziddVar.zzt;
        zzifu zzifuVar = ((zzidd) obj2).zzt;
        if (!zzifu.zza().equals(zzifuVar)) {
            if (zzifu.zza().equals(zzifuVarZzc)) {
                zzifuVarZzc = zzifu.zzc(zzifuVarZzc, zzifuVar);
            } else {
                zzifuVarZzc.zzm(zzifuVar);
            }
        }
        zziddVar.zzt = zzifuVarZzc;
    }

    static Object zzJ(Object obj, int i, List list, zzidj zzidjVar, Object obj2, zzift zziftVar) {
        if (zzidjVar == null) {
            return obj2;
        }
        if (!(list instanceof RandomAccess)) {
            Iterator it = list.iterator();
            while (it.hasNext()) {
                int iIntValue = ((Integer) it.next()).intValue();
                if (!zzidjVar.zza(iIntValue)) {
                    obj2 = zzK(obj, i, iIntValue, obj2, zziftVar);
                    it.remove();
                }
            }
            return obj2;
        }
        int size = list.size();
        int i2 = 0;
        for (int i3 = 0; i3 < size; i3++) {
            Integer num = (Integer) list.get(i3);
            int iIntValue2 = num.intValue();
            if (zzidjVar.zza(iIntValue2)) {
                if (i3 != i2) {
                    list.set(i2, num);
                }
                i2++;
            } else {
                obj2 = zzK(obj, i, iIntValue2, obj2, zziftVar);
            }
        }
        if (i2 != size) {
            list.subList(i2, size).clear();
        }
        return obj2;
    }

    static Object zzK(Object obj, int i, int i2, Object obj2, zzift zziftVar) {
        if (obj2 == null) {
            obj2 = zziftVar.zzh(obj);
        }
        zziftVar.zza(obj2, i, i2);
        return obj2;
    }

    public static void zza(int i, List list, zzigi zzigiVar, boolean z) throws IOException {
        if (list == null || list.isEmpty()) {
            return;
        }
        zzigiVar.zzC(i, list, z);
    }

    public static void zzb(int i, List list, zzigi zzigiVar, boolean z) throws IOException {
        if (list == null || list.isEmpty()) {
            return;
        }
        zzigiVar.zzB(i, list, z);
    }

    public static void zzc(int i, List list, zzigi zzigiVar, boolean z) throws IOException {
        if (list == null || list.isEmpty()) {
            return;
        }
        zzigiVar.zzy(i, list, z);
    }

    public static void zzd(int i, List list, zzigi zzigiVar, boolean z) throws IOException {
        if (list == null || list.isEmpty()) {
            return;
        }
        zzigiVar.zzz(i, list, z);
    }

    public static void zze(int i, List list, zzigi zzigiVar, boolean z) throws IOException {
        if (list == null || list.isEmpty()) {
            return;
        }
        zzigiVar.zzL(i, list, z);
    }

    public static void zzf(int i, List list, zzigi zzigiVar, boolean z) throws IOException {
        if (list == null || list.isEmpty()) {
            return;
        }
        zzigiVar.zzA(i, list, z);
    }

    public static void zzg(int i, List list, zzigi zzigiVar, boolean z) throws IOException {
        if (list == null || list.isEmpty()) {
            return;
        }
        zzigiVar.zzJ(i, list, z);
    }

    public static void zzh(int i, List list, zzigi zzigiVar, boolean z) throws IOException {
        if (list == null || list.isEmpty()) {
            return;
        }
        zzigiVar.zzw(i, list, z);
    }

    public static void zzi(int i, List list, zzigi zzigiVar, boolean z) throws IOException {
        if (list == null || list.isEmpty()) {
            return;
        }
        zzigiVar.zzH(i, list, z);
    }

    public static void zzj(int i, List list, zzigi zzigiVar, boolean z) throws IOException {
        if (list == null || list.isEmpty()) {
            return;
        }
        zzigiVar.zzK(i, list, z);
    }

    public static void zzk(int i, List list, zzigi zzigiVar, boolean z) throws IOException {
        if (list == null || list.isEmpty()) {
            return;
        }
        zzigiVar.zzx(i, list, z);
    }

    public static void zzl(int i, List list, zzigi zzigiVar, boolean z) throws IOException {
        if (list == null || list.isEmpty()) {
            return;
        }
        zzigiVar.zzI(i, list, z);
    }

    public static void zzm(int i, List list, zzigi zzigiVar, boolean z) throws IOException {
        if (list == null || list.isEmpty()) {
            return;
        }
        zzigiVar.zzD(i, list, z);
    }

    public static void zzn(int i, List list, zzigi zzigiVar, boolean z) throws IOException {
        if (list == null || list.isEmpty()) {
            return;
        }
        zzigiVar.zzE(i, list, z);
    }

    public static void zzo(int i, List list, zzigi zzigiVar) throws IOException {
        if (list == null || list.isEmpty()) {
            return;
        }
        zzigiVar.zzF(i, list);
    }

    public static void zzp(int i, List list, zzigi zzigiVar) throws IOException {
        if (list == null || list.isEmpty()) {
            return;
        }
        zzigiVar.zzG(i, list);
    }

    public static void zzq(int i, List list, zzigi zzigiVar, zzifg zzifgVar) throws IOException {
        if (list == null || list.isEmpty()) {
            return;
        }
        for (int i2 = 0; i2 < list.size(); i2++) {
            ((zzicj) zzigiVar).zzr(i, list.get(i2), zzifgVar);
        }
    }

    public static void zzr(int i, List list, zzigi zzigiVar, zzifg zzifgVar) throws IOException {
        if (list == null || list.isEmpty()) {
            return;
        }
        for (int i2 = 0; i2 < list.size(); i2++) {
            ((zzicj) zzigiVar).zzs(i, list.get(i2), zzifgVar);
        }
    }

    static int zzs(List list) {
        int size = list.size();
        int i = 0;
        if (size == 0) {
            return 0;
        }
        if (!(list instanceof zziec)) {
            int iZzG = 0;
            while (i < size) {
                iZzG += zzici.zzG(((Long) list.get(i)).longValue());
                i++;
            }
            return iZzG;
        }
        zziec zziecVar = (zziec) list;
        int iZzG2 = 0;
        while (i < size) {
            iZzG2 += zzici.zzG(zziecVar.zzc(i));
            i++;
        }
        return iZzG2;
    }

    static int zzt(List list) {
        int size = list.size();
        int i = 0;
        if (size == 0) {
            return 0;
        }
        if (!(list instanceof zziec)) {
            int iZzG = 0;
            while (i < size) {
                iZzG += zzici.zzG(((Long) list.get(i)).longValue());
                i++;
            }
            return iZzG;
        }
        zziec zziecVar = (zziec) list;
        int iZzG2 = 0;
        while (i < size) {
            iZzG2 += zzici.zzG(zziecVar.zzc(i));
            i++;
        }
        return iZzG2;
    }

    static int zzu(List list) {
        int size = list.size();
        int i = 0;
        if (size == 0) {
            return 0;
        }
        if (!(list instanceof zziec)) {
            int iZzG = 0;
            while (i < size) {
                long jLongValue = ((Long) list.get(i)).longValue();
                iZzG += zzici.zzG((jLongValue >> 63) ^ (jLongValue + jLongValue));
                i++;
            }
            return iZzG;
        }
        zziec zziecVar = (zziec) list;
        int iZzG2 = 0;
        while (i < size) {
            long jZzc = zziecVar.zzc(i);
            iZzG2 += zzici.zzG((jZzc >> 63) ^ (jZzc + jZzc));
            i++;
        }
        return iZzG2;
    }

    static int zzv(List list) {
        int size = list.size();
        int i = 0;
        if (size == 0) {
            return 0;
        }
        if (!(list instanceof zzide)) {
            int iZzG = 0;
            while (i < size) {
                iZzG += zzici.zzG(((Integer) list.get(i)).intValue());
                i++;
            }
            return iZzG;
        }
        zzide zzideVar = (zzide) list;
        int iZzG2 = 0;
        while (i < size) {
            iZzG2 += zzici.zzG(zzideVar.zzf(i));
            i++;
        }
        return iZzG2;
    }

    static int zzw(List list) {
        int size = list.size();
        int i = 0;
        if (size == 0) {
            return 0;
        }
        if (!(list instanceof zzide)) {
            int iZzG = 0;
            while (i < size) {
                iZzG += zzici.zzG(((Integer) list.get(i)).intValue());
                i++;
            }
            return iZzG;
        }
        zzide zzideVar = (zzide) list;
        int iZzG2 = 0;
        while (i < size) {
            iZzG2 += zzici.zzG(zzideVar.zzf(i));
            i++;
        }
        return iZzG2;
    }

    static int zzx(List list) {
        int size = list.size();
        int i = 0;
        if (size == 0) {
            return 0;
        }
        if (!(list instanceof zzide)) {
            int iZzF = 0;
            while (i < size) {
                iZzF += zzici.zzF(((Integer) list.get(i)).intValue());
                i++;
            }
            return iZzF;
        }
        zzide zzideVar = (zzide) list;
        int iZzF2 = 0;
        while (i < size) {
            iZzF2 += zzici.zzF(zzideVar.zzf(i));
            i++;
        }
        return iZzF2;
    }

    static int zzy(List list) {
        int size = list.size();
        int i = 0;
        if (size == 0) {
            return 0;
        }
        if (!(list instanceof zzide)) {
            int iZzF = 0;
            while (i < size) {
                int iIntValue = ((Integer) list.get(i)).intValue();
                iZzF += zzici.zzF((iIntValue >> 31) ^ (iIntValue + iIntValue));
                i++;
            }
            return iZzF;
        }
        zzide zzideVar = (zzide) list;
        int iZzF2 = 0;
        while (i < size) {
            int iZzf = zzideVar.zzf(i);
            iZzF2 += zzici.zzF((iZzf >> 31) ^ (iZzf + iZzf));
            i++;
        }
        return iZzF2;
    }

    static int zzz(List list) {
        return list.size() * 4;
    }
}
