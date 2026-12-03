package com.google.android.gms.internal.ads;

import java.lang.reflect.InvocationTargetException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzbcj extends zzbcp {
    private final zzbbj zzh;
    private long zzi;

    public zzbcj(zzbbc zzbbcVar, String str, String str2, zzaww zzawwVar, int i, int i2, zzbbj zzbbjVar) {
        super(zzbbcVar, "CX4J+2yEJ2HtJzNjBSAFoPZxV3S124qFqsrwrEik3kHdsHRX3oIIB4d/zi0EQ0fu", "gfLiyhD2OvLSOj6bwf+kcmK11rwQ90aeBshxHD6xXgk=", zzawwVar, i, 53);
        this.zzh = zzbbjVar;
        if (zzbbjVar != null) {
            this.zzi = zzbbjVar.zzc();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbcp
    protected final void zza() throws IllegalAccessException, InvocationTargetException {
        if (this.zzh != null) {
            this.zzd.zzH(((Long) this.zze.invoke(null, Long.valueOf(this.zzi))).longValue());
        }
    }
}
