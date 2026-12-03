package com.google.android.gms.internal.ads;

import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzbbw extends zzbcp {
    private final zzbbd zzh;

    public zzbbw(zzbbc zzbbcVar, String str, String str2, zzaww zzawwVar, int i, int i2, zzbbd zzbbdVar) {
        super(zzbbcVar, "4UiqdD16WGcqj9vsERkA6tbA4c/2yE/sXnYMi3TR5nPXoyMXncc0iB8g5zhndeqU", "5yR6P4d4j2VnbvLNLQtiv9yBd7AWiKZJ6Mp0Kq9QPto=", zzawwVar, i, 85);
        this.zzh = zzbbdVar;
    }

    @Override // com.google.android.gms.internal.ads.zzbcp
    protected final void zza() throws IllegalAccessException, InvocationTargetException {
        Method method = this.zze;
        zzbbd zzbbdVar = this.zzh;
        long[] jArr = (long[]) method.invoke(null, Long.valueOf(zzbbdVar.zzf()), Long.valueOf(zzbbdVar.zzg()), Long.valueOf(zzbbdVar.zzi()), Long.valueOf(zzbbdVar.zzh()));
        zzaww zzawwVar = this.zzd;
        synchronized (zzawwVar) {
            zzawwVar.zzY(jArr[0]);
            zzawwVar.zzZ(jArr[1]);
        }
    }
}
