package com.google.android.gms.internal.ads;

import java.lang.reflect.InvocationTargetException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzbbs extends zzbcp {
    private static volatile Long zzh;
    private static final Object zzi = new Object();

    public zzbbs(zzbbc zzbbcVar, String str, String str2, zzaww zzawwVar, int i, int i2) {
        super(zzbbcVar, "c2tDBlieP1HgAca8BbxZWeFItAa95IUNAJZ8eF9wTfwT8H+oJvTJgvb0TMn4OhPJ", "tm0zp+MQfD9mNSBt0r3mfYhq2ky3SeNyaSrFjHWQaT0=", zzawwVar, i, 44);
    }

    @Override // com.google.android.gms.internal.ads.zzbcp
    protected final void zza() throws IllegalAccessException, InvocationTargetException {
        if (zzh == null) {
            synchronized (zzi) {
                if (zzh == null) {
                    zzh = (Long) this.zze.invoke(null, null);
                }
            }
        }
        zzaww zzawwVar = this.zzd;
        synchronized (zzawwVar) {
            zzawwVar.zzB(zzh.longValue());
        }
    }
}
