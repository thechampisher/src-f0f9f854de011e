package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgsr extends zzgsw {
    zzgsr(zzgsy zzgsyVar, CharSequence charSequence, int i) {
        super(zzgsyVar, charSequence);
    }

    @Override // com.google.android.gms.internal.ads.zzgsw
    public final int zzc(int i) {
        int i2 = i + 4000;
        if (i2 < this.zzb.length()) {
            return i2;
        }
        return -1;
    }

    @Override // com.google.android.gms.internal.ads.zzgsw
    public final int zzd(int i) {
        return i;
    }
}
