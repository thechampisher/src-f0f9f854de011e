package com.google.android.gms.internal.ads;

import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import org.mozilla.geckoview.WebRequestError;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzghq extends zzgib {
    private static volatile Long zza;
    private static final Object zzb = new Object();

    zzghq(zzaww zzawwVar, zzggx zzggxVar, zzgph zzgphVar) {
        super("LnLz2VldsAgCLdUWsxw/gI1pSGb56FzdmTvWOEcugmdMSr1OfF9umRdEVfN6Z+Dt", "O5NNUdiBtdvcC3UfDUUfWNcn/8w9FXbWwThdyWJaiaQ=", zzawwVar, zzggxVar, zzgphVar.zza(WebRequestError.ERROR_DATA_URI_TOO_LONG));
    }

    @Override // com.google.android.gms.internal.ads.zzgib
    protected final void zza(Method method, zzaww zzawwVar) throws IllegalAccessException, InvocationTargetException {
        if (zza == null) {
            synchronized (zzb) {
                if (zza == null) {
                    Long l = (Long) method.invoke("", null);
                    if (l == null) {
                        throw null;
                    }
                    zza = l;
                }
            }
        }
        synchronized (zzawwVar) {
            if (zza != null) {
                zzawwVar.zzm(zza.longValue());
            }
        }
    }
}
