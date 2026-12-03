package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzaok implements Comparable {
    public final int zza;
    public final zzaof zzb;

    public zzaok(int i, zzaof zzaofVar) {
        this.zza = i;
        this.zzb = zzaofVar;
    }

    @Override // java.lang.Comparable
    public final /* bridge */ /* synthetic */ int compareTo(Object obj) {
        return Integer.compare(this.zza, ((zzaok) obj).zza);
    }
}
