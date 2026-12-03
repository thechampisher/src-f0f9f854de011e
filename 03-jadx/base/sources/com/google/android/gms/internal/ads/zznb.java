package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zznb {
    public static final zznb zza;
    public static final zznb zzb;
    public static final zznb zzc;
    public final long zzd;
    public final long zze;

    static {
        zznb zznbVar = new zznb(0L, 0L);
        zza = zznbVar;
        new zznb(Long.MAX_VALUE, Long.MAX_VALUE);
        zzb = new zznb(Long.MAX_VALUE, 0L);
        new zznb(0L, Long.MAX_VALUE);
        zzc = zznbVar;
    }

    public zznb(long j, long j2) {
        zzgsj.zza(j >= 0);
        zzgsj.zza(j2 >= 0);
        this.zzd = j;
        this.zze = j2;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && getClass() == obj.getClass()) {
            zznb zznbVar = (zznb) obj;
            if (this.zzd == zznbVar.zzd && this.zze == zznbVar.zze) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        return (((int) this.zzd) * 31) + ((int) this.zze);
    }
}
