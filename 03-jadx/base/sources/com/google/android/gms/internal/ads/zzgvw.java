package com.google.android.gms.internal.ads;

import java.util.Arrays;
import java.util.Collection;
import java.util.Objects;
import java.util.Set;
import java.util.SortedSet;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public abstract class zzgvw<E> extends zzgvi<E> implements Set<E> {
    private transient zzgvm zza;

    zzgvw() {
    }

    public static zzgvw zzh() {
        return zzgxn.zza;
    }

    public static zzgvw zzi(Object obj) {
        return new zzgxx(obj);
    }

    public static zzgvw zzj(Object obj, Object obj2) {
        return zzv(2, obj, obj2);
    }

    public static zzgvw zzk(Object obj, Object obj2, Object obj3) {
        return zzv(3, obj, obj2, obj3);
    }

    public static zzgvw zzl(Object obj, Object obj2, Object obj3, Object obj4, Object obj5) {
        return zzv(5, obj, obj2, obj3, obj4, obj5);
    }

    @SafeVarargs
    public static zzgvw zzm(Object obj, Object obj2, Object obj3, Object obj4, Object obj5, Object obj6, Object... objArr) {
        int length = objArr.length;
        int i = length + 6;
        Object[] objArr2 = new Object[i];
        objArr2[0] = obj;
        objArr2[1] = obj2;
        objArr2[2] = obj3;
        objArr2[3] = obj4;
        objArr2[4] = obj5;
        objArr2[5] = obj6;
        System.arraycopy(objArr, 0, objArr2, 6, length);
        return zzv(i, objArr2);
    }

    static int zzn(int i) {
        int iMax = Math.max(i, 2);
        if (iMax >= 751619276) {
            zzgsj.zzb(iMax < 1073741824, "collection too large");
            return 1073741824;
        }
        int iHighestOneBit = Integer.highestOneBit(iMax - 1);
        do {
            iHighestOneBit += iHighestOneBit;
        } while (((double) iHighestOneBit) * 0.7d < iMax);
        return iHighestOneBit;
    }

    public static zzgvw zzo(Collection collection) {
        if ((collection instanceof zzgvw) && !(collection instanceof SortedSet)) {
            zzgvw zzgvwVar = (zzgvw) collection;
            if (!zzgvwVar.zzf()) {
                return zzgvwVar;
            }
        }
        Object[] array = collection.toArray();
        return zzv(array.length, array);
    }

    public static zzgvw zzp(Object[] objArr) {
        int length = objArr.length;
        if (length != 0) {
            return length != 1 ? zzv(length, (Object[]) objArr.clone()) : new zzgxx(objArr[0]);
        }
        return zzgxn.zza;
    }

    public static zzgvv zzs(int i) {
        zzgui.zzb(i, "expectedSize");
        return new zzgvv(i, true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean zzw(int i, int i2) {
        return i < (i2 >> 1) + (i2 >> 2);
    }

    @Override // java.util.Collection, java.util.Set
    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if ((obj instanceof zzgvw) && zzq() && ((zzgvw) obj).zzq() && hashCode() != obj.hashCode()) {
            return false;
        }
        return zzgxw.zzd(this, obj);
    }

    @Override // java.util.Collection, java.util.Set
    public int hashCode() {
        return zzgxw.zzc(this);
    }

    @Override // com.google.android.gms.internal.ads.zzgvi, java.util.AbstractCollection, java.util.Collection, java.lang.Iterable
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public abstract zzgya iterator();

    @Override // com.google.android.gms.internal.ads.zzgvi
    public zzgvm zze() {
        zzgvm zzgvmVar = this.zza;
        if (zzgvmVar != null) {
            return zzgvmVar;
        }
        zzgvm zzgvmVarZzr = zzr();
        this.zza = zzgvmVarZzr;
        return zzgvmVarZzr;
    }

    boolean zzq() {
        return false;
    }

    zzgvm zzr() {
        Object[] array = toArray();
        int i = zzgvm.zzd;
        return zzgvm.zzt(array, array.length);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static zzgvw zzv(int i, Object... objArr) {
        if (i == 0) {
            return zzgxn.zza;
        }
        if (i == 1) {
            return new zzgxx(Objects.requireNonNull(objArr[0]));
        }
        int iZzn = zzn(i);
        Object[] objArr2 = new Object[iZzn];
        int i2 = iZzn - 1;
        int i3 = 0;
        int i4 = 0;
        for (int i5 = 0; i5 < i; i5++) {
            Object obj = objArr[i5];
            zzgxf.zzb(obj, i5);
            int iHashCode = obj.hashCode();
            int iZza = zzgvf.zza(iHashCode);
            while (true) {
                int i6 = iZza & i2;
                Object obj2 = objArr2[i6];
                if (obj2 == null) {
                    objArr[i4] = obj;
                    objArr2[i6] = obj;
                    i3 += iHashCode;
                    i4++;
                    break;
                }
                if (obj2.equals(obj)) {
                    break;
                }
                iZza++;
            }
        }
        Arrays.fill(objArr, i4, i, (Object) null);
        if (i4 == 1) {
            return new zzgxx(Objects.requireNonNull(objArr[0]));
        }
        if (zzn(i4) < iZzn / 2) {
            return zzv(i4, objArr);
        }
        if (zzw(i4, objArr.length)) {
            objArr = Arrays.copyOf(objArr, i4);
        }
        return new zzgxn(objArr, i3, objArr2, i2, i4);
    }
}
