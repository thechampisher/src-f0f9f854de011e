package com.google.android.gms.internal.ads;

import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.Arrays;
import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgic extends zzgib {
    private final Map zza;
    private final zzgdc zzb;

    zzgic(zzaww zzawwVar, zzggx zzggxVar, zzgdc zzgdcVar, Map map, zzgph zzgphVar) {
        super("3C7tmJb0d5pf/hRmYEQpQhCs2Y4SBBA10WaO0lPIp990JBb4RAj6ScHtvOa/01Zj", "hlKqTZC3ErvjmmmepJ9Kbv+irMeVbw+4qVxtmegbn/s=", zzawwVar, zzggxVar, zzgphVar.zza(122));
        this.zza = map;
        this.zzb = zzgdcVar;
    }

    @Override // com.google.android.gms.internal.ads.zzgib
    protected final void zza(Method method, zzaww zzawwVar) throws IllegalAccessException, InvocationTargetException {
        Long[] lArr = new Long[9];
        Arrays.fill((Object[]) lArr, (Object) (-1L));
        Map map = this.zza;
        lArr[0] = (Long) zzgsg.zza((Long) map.get("tcq"), -1L);
        lArr[1] = (Long) zzgsg.zza((Long) map.get("tpq"), -1L);
        lArr[2] = (Long) zzgsg.zza((Long) map.get("tcv"), -1L);
        lArr[3] = (Long) zzgsg.zza((Long) map.get("tpv"), -1L);
        lArr[4] = (Long) zzgsg.zza((Long) map.get("tchv"), -1L);
        lArr[5] = (Long) zzgsg.zza((Long) map.get("tphv"), -1L);
        lArr[6] = (Long) zzgsg.zza((Long) map.get("tcc"), -1L);
        lArr[7] = (Long) zzgsg.zza((Long) map.get("tpc"), -1L);
        lArr[8] = (Long) zzgsg.zza((Long) map.get("tst"), -1L);
        for (int i = 0; i < 9; i++) {
            if (lArr[i] == null) {
                lArr[i] = -1L;
            }
        }
        Long[] lArr2 = (Long[]) method.invoke("", lArr, Integer.valueOf(this.zzb.ordinal()));
        lArr2.getClass();
        Long[] lArr3 = lArr2;
        synchronized (zzawwVar) {
            zzawwVar.zzac(lArr3[0].longValue());
            zzawwVar.zzs(lArr3[1].longValue());
            zzawwVar.zzn(lArr3[2].longValue());
            zzawwVar.zzk(lArr3[3].longValue());
            zzawwVar.zzY(lArr3[4].longValue());
            zzawwVar.zzZ(lArr3[5].longValue());
            zzawwVar.zzF(lArr3[6].longValue());
            zzawwVar.zzG(lArr3[7].longValue());
        }
    }
}
