package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzqh {
    public static final zzqh zza = new zzqg().zzd();
    public final boolean zzb;
    public final boolean zzc;
    public final boolean zzd;

    /* synthetic */ zzqh(zzqg zzqgVar, byte[] bArr) {
        this.zzb = zzqgVar.zze();
        this.zzc = zzqgVar.zzf();
        this.zzd = zzqgVar.zzg();
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && getClass() == obj.getClass()) {
            zzqh zzqhVar = (zzqh) obj;
            if (this.zzb == zzqhVar.zzb && this.zzc == zzqhVar.zzc && this.zzd == zzqhVar.zzd) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        boolean z = this.zzb;
        boolean z2 = this.zzc;
        return ((z ? 1 : 0) << 2) + (z2 ? 1 : 0) + (z2 ? 1 : 0) + (this.zzd ? 1 : 0);
    }
}
