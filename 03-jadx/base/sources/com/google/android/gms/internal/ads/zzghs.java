package com.google.android.gms.internal.ads;

import android.net.NetworkCapabilities;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzghs extends zzgib {
    private final Map zza;

    zzghs(zzaww zzawwVar, zzggx zzggxVar, Map map, zzgph zzgphVar) {
        super("VSzZfCT+pvCx8LwegI0TS/ZPIQx+ZenwqrcEzBMjHIPfk051aLuNHsupsaBraeG2", "bg28ORLjEAuhdaZ9TtYWqVJwU6rvL8V+cHqM4/spgEI=", zzawwVar, zzggxVar, zzgphVar.zza(118));
        this.zza = map;
    }

    @Override // com.google.android.gms.internal.ads.zzgib
    protected final void zza(Method method, zzaww zzawwVar) throws IllegalAccessException, InvocationTargetException {
        Map map = this.zza;
        Object[] objArr = (Object[]) method.invoke("", (NetworkCapabilities) map.get("ntc"), (Long) map.get("vs"), (Long) map.get("vf"));
        objArr.getClass();
        Object[] objArr2 = objArr;
        synchronized (zzawwVar) {
            zzawwVar.zzf(((Long) objArr2[0]).longValue());
            long jLongValue = ((Long) objArr2[1]).longValue();
            if (jLongValue >= 0) {
                zzawwVar.zzW(jLongValue);
            }
            long jLongValue2 = ((Long) objArr2[2]).longValue();
            if (jLongValue2 >= 0) {
                zzawwVar.zzX(jLongValue2);
            }
        }
    }
}
