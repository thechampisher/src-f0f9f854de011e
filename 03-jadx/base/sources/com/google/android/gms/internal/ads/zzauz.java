package com.google.android.gms.internal.ads;

import java.util.Comparator;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzauz implements Comparator {
    @Override // java.util.Comparator
    public final /* synthetic */ int compare(Object obj, Object obj2) {
        int length;
        zzava zzavaVar = (zzava) obj;
        zzava zzavaVar2 = (zzava) obj2;
        int i = 0;
        int i2 = 0;
        while (true) {
            length = zzavaVar.zza.length;
            if (i >= length || i2 >= zzavaVar2.zza.length) {
                break;
            }
            int iCompare = Integer.compare(zzava.zzg(zzavaVar.zzb(i)), zzava.zzg(zzavaVar2.zzb(i2)));
            if (iCompare != 0) {
                return iCompare;
            }
            i++;
            i2++;
        }
        return Integer.compare(length, zzavaVar2.zza.length);
    }
}
