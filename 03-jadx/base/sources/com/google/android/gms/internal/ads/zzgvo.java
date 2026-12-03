package com.google.android.gms.internal.ads;

import java.util.Arrays;
import java.util.Collection;
import java.util.Iterator;
import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzgvo {
    Object[] zza;
    int zzb;
    zzgvn zzc;

    public zzgvo() {
        this(4);
    }

    private final void zze(int i) {
        Object[] objArr = this.zza;
        int length = objArr.length;
        int i2 = i + i;
        if (i2 > length) {
            this.zza = Arrays.copyOf(objArr, zzgvh.zze(length, i2));
        }
    }

    private final zzgvp zzf(boolean z) {
        zzgvn zzgvnVar;
        zzgvn zzgvnVar2;
        if (z && (zzgvnVar2 = this.zzc) != null) {
            throw zzgvnVar2.zza();
        }
        zzgxm zzgxmVarZzk = zzgxm.zzk(this.zzb, this.zza, this);
        if (!z || (zzgvnVar = this.zzc) == null) {
            return zzgxmVarZzk;
        }
        throw zzgvnVar.zza();
    }

    public final zzgvo zza(Object obj, Object obj2) {
        zze(this.zzb + 1);
        zzgui.zza(obj, obj2);
        Object[] objArr = this.zza;
        int i = this.zzb;
        int i2 = i + i;
        objArr[i2] = obj;
        objArr[i2 + 1] = obj2;
        this.zzb = i + 1;
        return this;
    }

    public final zzgvo zzb(Iterable iterable) {
        if (iterable instanceof Collection) {
            zze(this.zzb + ((Collection) iterable).size());
        }
        Iterator it = iterable.iterator();
        while (it.hasNext()) {
            Map.Entry entry = (Map.Entry) it.next();
            zza(entry.getKey(), entry.getValue());
        }
        return this;
    }

    public final zzgvp zzc() {
        return zzf(true);
    }

    public final zzgvp zzd() {
        return zzf(false);
    }

    zzgvo(int i) {
        this.zza = new Object[i + i];
        this.zzb = 0;
    }
}
