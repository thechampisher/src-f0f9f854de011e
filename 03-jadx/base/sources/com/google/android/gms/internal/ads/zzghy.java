package com.google.android.gms.internal.ads;

import android.content.Context;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzghy extends zzgib {
    private static final Long zza = -1L;
    private final zzgdc zzb;
    private final Context zzc;
    private final Map zzd;

    zzghy(zzaww zzawwVar, zzggx zzggxVar, zzgdc zzgdcVar, Context context, Map map, zzgph zzgphVar) {
        super("ju62yFNJHN8vdpOM+JrDRAc8G9KfYSjRkuRugbdLT++2pc5oKZ74NzHCgmpYJ0Ff", "U00GW56du8w3dzqFubsusejDcFP4elfceOuNjWDRkuM=", zzawwVar, zzggxVar, zzgphVar.zza(121));
        this.zzb = zzgdcVar;
        this.zzc = context;
        this.zzd = map;
    }

    @Override // com.google.android.gms.internal.ads.zzgib
    protected final void zza(Method method, zzaww zzawwVar) throws IllegalAccessException, InvocationTargetException {
        zzgdc zzgdcVar = this.zzb;
        Object[] objArr = (Object[]) method.invoke("", Integer.valueOf(zzgdcVar.ordinal()), this.zzc, zzgsg.zza(this.zzd.get("up"), true));
        objArr.getClass();
        Object[] objArr2 = objArr;
        synchronized (zzawwVar) {
            if (zzgdcVar == zzgdc.QUERY) {
                Object obj = objArr2[0];
                Long l = zza;
                zzawwVar.zzq(((Long) zzgsg.zza(obj, l)).longValue());
                zzawwVar.zzr(((Long) zzgsg.zza(objArr2[1], l)).longValue());
            }
            zzawwVar.zzg(((Long) objArr2[2]).longValue());
            zzawwVar.zzQ(((Long) objArr2[3]).longValue());
        }
    }
}
