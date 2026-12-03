package com.google.android.gms.internal.ads;

import java.lang.reflect.InvocationTargetException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzbca extends zzbcp {
    private final zzbaf zzh;
    private final long zzi;
    private final long zzj;

    public zzbca(zzbbc zzbbcVar, String str, String str2, zzaww zzawwVar, int i, int i2, zzbaf zzbafVar, long j, long j2) {
        super(zzbbcVar, "0RGuaC1LZ8p4RZIWK5IFPvVh1XqX7pdLKGQgqTXZ1mkub6VwNtebK8xyUGpHkvMn", "mIcXOfgrOloP6pQFjXZ3aL2iJ7mq+own2SaqzDvu6Tk=", zzawwVar, i, 11);
        this.zzh = zzbafVar;
        this.zzi = j;
        this.zzj = j2;
    }

    @Override // com.google.android.gms.internal.ads.zzbcp
    protected final void zza() throws IllegalAccessException, InvocationTargetException {
        zzbaf zzbafVar = this.zzh;
        if (zzbafVar != null) {
            zzbad zzbadVar = new zzbad((String) this.zze.invoke(null, zzbafVar.zzb(), Long.valueOf(this.zzi), Long.valueOf(this.zzj)));
            zzaww zzawwVar = this.zzd;
            synchronized (zzawwVar) {
                zzawwVar.zzf(zzbadVar.zza.longValue());
                if (zzbadVar.zzb.longValue() >= 0) {
                    zzawwVar.zzW(zzbadVar.zzb.longValue());
                }
                if (zzbadVar.zzc.longValue() >= 0) {
                    zzawwVar.zzX(zzbadVar.zzc.longValue());
                }
            }
        }
    }
}
