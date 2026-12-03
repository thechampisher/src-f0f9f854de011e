package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzzs implements Comparable {
    private final boolean zza;
    private final boolean zzb;

    public zzzs(zzv zzvVar, int i) {
        this.zza = 1 == (zzvVar.zze & 1);
        this.zzb = zzmv.zzac(i, false);
    }

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final int compareTo(zzzs zzzsVar) {
        return zzguz.zzg().zzd(this.zzb, zzzsVar.zzb).zzd(this.zza, zzzsVar.zza).zze();
    }
}
