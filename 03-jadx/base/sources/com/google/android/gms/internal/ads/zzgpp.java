package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgpp extends zzgpx {
    private String zza;
    private String zzb;

    zzgpp() {
    }

    @Override // com.google.android.gms.internal.ads.zzgpx
    public final zzgpx zza(String str) {
        this.zza = str;
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzgpx
    public final zzgpx zzb(String str) {
        this.zzb = str;
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzgpx
    public final zzgpy zzc() {
        return new zzgpq(this.zza, this.zzb, null);
    }
}
