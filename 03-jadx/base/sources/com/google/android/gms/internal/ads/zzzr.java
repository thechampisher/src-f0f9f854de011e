package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzzr extends zzaab implements Comparable {
    private final int zze;
    private final int zzf;

    public zzzr(int i, zzbg zzbgVar, int i2, zzzu zzzuVar, int i3) {
        super(i, zzbgVar, i2);
        this.zze = zzmv.zzac(i3, zzzuVar.zzV) ? 1 : 0;
        this.zzf = this.zzd.zzc();
    }

    @Override // com.google.android.gms.internal.ads.zzaab
    public final int zza() {
        return this.zze;
    }

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: zzb, reason: merged with bridge method [inline-methods] */
    public final int compareTo(zzzr zzzrVar) {
        return Integer.compare(this.zzf, zzzrVar.zzf);
    }

    @Override // com.google.android.gms.internal.ads.zzaab
    public final /* bridge */ /* synthetic */ boolean zzc(zzaab zzaabVar) {
        return false;
    }
}
