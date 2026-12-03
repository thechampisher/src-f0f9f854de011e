package com.google.android.gms.internal.ads;

import android.content.Context;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import org.mozilla.geckoview.WebRequestError;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzghm extends zzgib {
    private final Context zza;

    zzghm(zzaww zzawwVar, zzggx zzggxVar, Context context, zzgph zzgphVar) {
        super("TLZCmU0x9anCWqgVto7xVY4NNtTUothbyT8YtJbBk6wCkprrqZtv1vRI0MYh9hgR", "yzNmxIX5Hh+MF/epE7p9cEJt+a1hEMcJ4cmrMjNy3hU=", zzawwVar, zzggxVar, zzgphVar.zza(WebRequestError.ERROR_OFFLINE));
        this.zza = context;
    }

    @Override // com.google.android.gms.internal.ads.zzgib
    protected final void zza(Method method, zzaww zzawwVar) throws IllegalAccessException, InvocationTargetException {
        Object[] objArr = (Object[]) method.invoke("", this.zza);
        objArr.getClass();
        Object[] objArr2 = objArr;
        synchronized (zzawwVar) {
            zzawwVar.zzO(((Integer) objArr2[0]).intValue());
            int i = 1;
            zzawwVar.zzd(((Integer) objArr2[1]).intValue());
            zzawwVar.zze(((Integer) objArr2[2]).intValue());
            zzawwVar.zzab(((Integer) objArr2[3]).intValue());
            Boolean bool = (Boolean) objArr2[4];
            if (bool == null) {
                zzawwVar.zzaf(3);
            } else {
                zzawwVar.zzaf(true != bool.booleanValue() ? 1 : 2);
            }
            Boolean bool2 = (Boolean) objArr2[5];
            if (bool2 == null) {
                zzawwVar.zzae(3);
            } else {
                if (true == bool2.booleanValue()) {
                    i = 2;
                }
                zzawwVar.zzae(i);
            }
        }
    }
}
