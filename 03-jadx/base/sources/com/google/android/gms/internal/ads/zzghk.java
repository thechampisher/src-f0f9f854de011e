package com.google.android.gms.internal.ads;

import androidx.exifinterface.media.ExifInterface;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzghk extends zzgib {
    zzghk(zzaww zzawwVar, zzggx zzggxVar, zzgph zzgphVar) {
        super("JOb9Buu0xYdd70+iJ6c7WX6Kut4r4Ef081tgABoKx9/u6Dz7WlTYtZ23r21T1f+C", "UzlzBUBLop/DRthrjF82KPxakiUrCM4ZAxVINA2Oe5I=", zzawwVar, zzggxVar, zzgphVar.zza(114));
    }

    @Override // com.google.android.gms.internal.ads.zzgib
    protected final void zza(Method method, zzaww zzawwVar) throws IllegalAccessException, InvocationTargetException {
        synchronized (zzawwVar) {
            zzawwVar.zza(ExifInterface.LONGITUDE_EAST);
            zzawwVar.zzB(0L);
            zzawwVar.zzV("D");
        }
        Object[] objArr = (Object[]) method.invoke("", null);
        objArr.getClass();
        Object[] objArr2 = objArr;
        synchronized (zzawwVar) {
            zzawwVar.zza((String) objArr2[0]);
            zzawwVar.zzB(((Long) objArr2[1]).longValue());
            zzawwVar.zzV((String) objArr2[2]);
        }
    }
}
