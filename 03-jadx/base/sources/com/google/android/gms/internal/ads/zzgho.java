package com.google.android.gms.internal.ads;

import androidx.media3.extractor.metadata.dvbsi.AppInfoTableDecoder;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgho extends zzgib {
    private final zzgcf zza;

    zzgho(zzaww zzawwVar, zzggx zzggxVar, zzgcf zzgcfVar, zzgph zzgphVar) {
        super("4JCNvBGRrltDZX1JKmPsd19jRtkQ1aBheHJNTTSBK2m1LbMbYP/nr4MLIajLzrl+", "J4ArPiSLifh8udYYyy6hjdkt30IARN6RMk8qhDUmFlw=", zzawwVar, zzggxVar, zzgphVar.zza(AppInfoTableDecoder.APPLICATION_INFORMATION_TABLE_ID));
        this.zza = zzgcfVar;
    }

    @Override // com.google.android.gms.internal.ads.zzgib
    protected final void zza(Method method, zzaww zzawwVar) throws IllegalAccessException, InvocationTargetException {
        Object[] objArr = (Object[]) method.invoke("", this.zza.zzd());
        objArr.getClass();
        Object[] objArr2 = objArr;
        synchronized (zzawwVar) {
            zzawwVar.zzb((String) objArr2[0]);
            zzawwVar.zzaa((String) objArr2[1]);
        }
    }
}
