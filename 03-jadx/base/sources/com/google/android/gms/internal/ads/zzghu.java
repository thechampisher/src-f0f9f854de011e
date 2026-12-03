package com.google.android.gms.internal.ads;

import android.content.Context;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzghu extends zzgib {
    private final Context zza;

    zzghu(zzaww zzawwVar, zzggx zzggxVar, Context context, zzgph zzgphVar) {
        super("YhSZqy9Zfaxn9O7y7/EAKgoWTn9fxPrvRmYr6ny8/6rj0Mc104w+Q2+fKZJpo534", "SDb/oFZjAKxCcrbii0O/tDdmoot2oN22zRdjHoI1zas=", zzawwVar, zzggxVar, zzgphVar.zza(119));
        this.zza = context;
    }

    @Override // com.google.android.gms.internal.ads.zzgib
    protected final void zza(Method method, zzaww zzawwVar) throws IllegalAccessException, InvocationTargetException {
        Object[] objArr = (Object[]) method.invoke("", this.zza);
        objArr.getClass();
        Object[] objArr2 = objArr;
        synchronized (zzawwVar) {
            zzawwVar.zzc(((Long) objArr2[0]).longValue());
            zzawwVar.zzP(((Long) objArr2[1]).longValue());
        }
    }
}
