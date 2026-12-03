package com.google.android.gms.internal.ads;

import java.util.ArrayDeque;
import java.util.Arrays;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzifd {
    static final /* synthetic */ zzibz zza(zzibz zzibzVar, zzibz zzibzVar2, ArrayDeque arrayDeque) {
        zzb(zzibzVar, arrayDeque);
        zzb(zzibzVar2, arrayDeque);
        zzibz zziffVar = (zzibz) arrayDeque.pop();
        while (!arrayDeque.isEmpty()) {
            zziffVar = new zziff((zzibz) arrayDeque.pop(), zziffVar, null);
        }
        return zziffVar;
    }

    private static final void zzb(zzibz zzibzVar, ArrayDeque arrayDeque) {
        byte[] bArr;
        if (!zzibzVar.zzp()) {
            if (!(zzibzVar instanceof zziff)) {
                String strValueOf = String.valueOf(zzibzVar.getClass());
                String.valueOf(strValueOf);
                throw new IllegalArgumentException("Has a new type of ByteString been created? Found ".concat(String.valueOf(strValueOf)));
            }
            zziff zziffVar = (zziff) zzibzVar;
            zzb(zziffVar.zzn(), arrayDeque);
            zzb(zziffVar.zzE(), arrayDeque);
            return;
        }
        int iZzc = zzc(zzibzVar.zzb(), arrayDeque);
        int iZzm = zziff.zzm(iZzc + 1);
        if (arrayDeque.isEmpty() || ((zzibz) arrayDeque.peek()).zzb() >= iZzm) {
            arrayDeque.push(zzibzVar);
            return;
        }
        int iZzm2 = zziff.zzm(iZzc);
        zzibz zziffVar2 = (zzibz) arrayDeque.pop();
        while (true) {
            bArr = null;
            if (arrayDeque.isEmpty() || ((zzibz) arrayDeque.peek()).zzb() >= iZzm2) {
                break;
            } else {
                zziffVar2 = new zziff((zzibz) arrayDeque.pop(), zziffVar2, bArr);
            }
        }
        zziff zziffVar3 = new zziff(zziffVar2, zzibzVar, bArr);
        while (!arrayDeque.isEmpty()) {
            if (((zzibz) arrayDeque.peek()).zzb() >= zziff.zzm(zzc(zziffVar3.zzb(), arrayDeque) + 1)) {
                break;
            } else {
                zziffVar3 = new zziff((zzibz) arrayDeque.pop(), zziffVar3, bArr);
            }
        }
        arrayDeque.push(zziffVar3);
    }

    private static final int zzc(int i, ArrayDeque arrayDeque) {
        int iBinarySearch = Arrays.binarySearch(zziff.zzb, i);
        return iBinarySearch < 0 ? (-(iBinarySearch + 1)) - 1 : iBinarySearch;
    }
}
