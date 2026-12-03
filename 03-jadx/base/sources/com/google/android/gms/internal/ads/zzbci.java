package com.google.android.gms.internal.ads;

import java.lang.reflect.InvocationTargetException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzbci extends zzbcp {
    public zzbci(zzbbc zzbbcVar, String str, String str2, zzaww zzawwVar, int i, int i2) {
        super(zzbbcVar, "Qz9CKMoDCHphOXPELo049qp61nrfn738aUeATKOiX7hq+kw0ujtW3xI/vlQKBh37", "bze+wYBAHEMh8JSXqo0+D4B3Aq+R4fX2jHr7eo7ufbY=", zzawwVar, i, 51);
    }

    @Override // com.google.android.gms.internal.ads.zzbcp
    protected final void zza() throws IllegalAccessException, InvocationTargetException {
        zzaww zzawwVar = this.zzd;
        synchronized (zzawwVar) {
            zzbax zzbaxVar = new zzbax((String) this.zze.invoke(null, null));
            zzawwVar.zzF(zzbaxVar.zza.longValue());
            zzawwVar.zzG(zzbaxVar.zzb.longValue());
        }
    }
}
