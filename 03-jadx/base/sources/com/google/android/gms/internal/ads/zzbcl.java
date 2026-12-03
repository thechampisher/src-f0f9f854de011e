package com.google.android.gms.internal.ads;

import java.lang.reflect.InvocationTargetException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzbcl extends zzbcp {
    public zzbcl(zzbbc zzbbcVar, String str, String str2, zzaww zzawwVar, int i, int i2) {
        super(zzbbcVar, "GkIdfnRezKvEfAeB5157D8Ci3lpp/e7Oge9xr/GzO3KjC7JXvYHgpg7VRCtGuOw4", "kXUmyuEurXcq5mqFokC5oFFCqidwlGAMD9JpJXYa0Mk=", zzawwVar, i, 48);
    }

    @Override // com.google.android.gms.internal.ads.zzbcp
    protected final void zza() throws IllegalAccessException, InvocationTargetException {
        zzaww zzawwVar = this.zzd;
        zzawwVar.zzae(3);
        boolean zBooleanValue = ((Boolean) this.zze.invoke(null, this.zza.zzb())).booleanValue();
        synchronized (zzawwVar) {
            try {
                if (zBooleanValue) {
                    zzawwVar.zzae(2);
                } else {
                    zzawwVar.zzae(1);
                }
            } catch (Throwable th) {
                throw th;
            }
        }
    }
}
