package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzqt {
    public final int zza;
    public final int zzb;
    public final int zzc;
    public final boolean zzd = false;
    public final int zze;
    public final zzd zzf;
    public final int zzg;
    public final int zzh;

    /* synthetic */ zzqt(zzqs zzqsVar, byte[] bArr) {
        this.zza = zzqsVar.zzi();
        this.zzb = zzqsVar.zzj();
        this.zzc = zzqsVar.zzk();
        this.zze = zzqsVar.zzl();
        this.zzf = zzqsVar.zzm();
        this.zzg = zzqsVar.zzn();
        this.zzh = zzqsVar.zzo();
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && getClass() == obj.getClass()) {
            zzqt zzqtVar = (zzqt) obj;
            if (this.zza == zzqtVar.zza && this.zzb == zzqtVar.zzb && this.zzc == zzqtVar.zzc && this.zze == zzqtVar.zze && this.zzg == zzqtVar.zzg && this.zzh == zzqtVar.zzh && this.zzf.equals(zzqtVar.zzf)) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        return Objects.hash(Integer.valueOf(this.zza), Integer.valueOf(this.zzb), Integer.valueOf(this.zzc), false, false, Integer.valueOf(this.zze), this.zzf, Integer.valueOf(this.zzg), Integer.valueOf(this.zzh), false, false);
    }
}
