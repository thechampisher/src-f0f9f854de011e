package com.google.android.gms.internal.ads;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzaeu {
    private final Map zza = new LinkedHashMap();

    public final void zza(zzaet zzaetVar) {
        long[] jArr = zzaetVar.zze;
        if (jArr.length > 0) {
            Map map = this.zza;
            if (map.containsKey(Long.valueOf(jArr[0]))) {
                return;
            }
            map.put(Long.valueOf(jArr[0]), zzaetVar);
        }
    }

    public final zzaet zzb() {
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        ArrayList arrayList3 = new ArrayList();
        ArrayList arrayList4 = new ArrayList();
        for (zzaet zzaetVar : this.zza.values()) {
            arrayList.add(zzaetVar.zzb);
            arrayList2.add(zzaetVar.zzc);
            arrayList3.add(zzaetVar.zzd);
            arrayList4.add(zzaetVar.zze);
        }
        int[][] iArr = (int[][]) arrayList.toArray(new int[arrayList.size()][]);
        long length = 0;
        for (int[] iArr2 : iArr) {
            length += (long) iArr2.length;
        }
        int i = (int) length;
        zzgsj.zze(length == ((long) i), "the total number of elements (%s) in the arrays must fit in an int", length);
        int[] iArr3 = new int[i];
        int i2 = 0;
        for (int[] iArr4 : iArr) {
            int length2 = iArr4.length;
            System.arraycopy(iArr4, 0, iArr3, i2, length2);
            i2 += length2;
        }
        return new zzaet(iArr3, zzgzj.zza((long[][]) arrayList2.toArray(new long[arrayList2.size()][])), zzgzj.zza((long[][]) arrayList3.toArray(new long[arrayList3.size()][])), zzgzj.zza((long[][]) arrayList4.toArray(new long[arrayList4.size()][])));
    }
}
