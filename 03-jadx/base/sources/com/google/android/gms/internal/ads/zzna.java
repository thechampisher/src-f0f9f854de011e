package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzna {
    public static final zzna zza = new zzna(new zzmz());
    public final zzgvw zzb;
    public final Double zzc = null;
    public final Double zzd = null;
    public final boolean zze = true;
    public final boolean zzf = true;
    public final boolean zzi = true;
    public final boolean zzg = true;
    public final boolean zzh = true;

    private zzna(zzmz zzmzVar) {
        this.zzb = zzmzVar.zza();
    }

    public final boolean equals(Object obj) {
        if (!(obj instanceof zzna)) {
            return false;
        }
        zzna zznaVar = (zzna) obj;
        if (!this.zzb.equals(zznaVar.zzb)) {
            return false;
        }
        boolean z = zznaVar.zzf;
        boolean z2 = zznaVar.zzi;
        Double d = zznaVar.zzc;
        Double d2 = zznaVar.zzd;
        boolean z3 = zznaVar.zze;
        boolean z4 = zznaVar.zzg;
        boolean z5 = zznaVar.zzh;
        return true;
    }

    public final int hashCode() {
        return Objects.hash(this.zzb, null, null, true, true, true, true, true);
    }
}
