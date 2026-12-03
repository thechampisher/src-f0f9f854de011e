package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzaat {
    public final int zza;
    public final zzmw[] zzb;
    public final zzaal[] zzc;
    public final zzbn zzd;
    public final Object zze;

    public zzaat(zzmw[] zzmwVarArr, zzaal[] zzaalVarArr, zzbn zzbnVar, Object obj) {
        int length = zzmwVarArr.length;
        zzgsj.zza(length == zzaalVarArr.length);
        this.zzb = zzmwVarArr;
        this.zzc = (zzaal[]) zzaalVarArr.clone();
        this.zzd = zzbnVar;
        this.zze = obj;
        this.zza = length;
    }

    public final boolean zza(int i) {
        return this.zzb[i] != null;
    }

    public final boolean zzb(zzaat zzaatVar, int i) {
        return zzaatVar != null && Objects.equals(this.zzb[i], zzaatVar.zzb[i]) && Objects.equals(this.zzc[i], zzaatVar.zzc[i]);
    }
}
