package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzaup implements zzauo {
    @Override // com.google.android.gms.internal.ads.zzauo
    public final byte zza(zzava zzavaVar, int i) {
        return zzavaVar.zzb(i);
    }

    @Override // com.google.android.gms.internal.ads.zzauo
    public final zzava zzb(zzava zzavaVar, int i, int i2) {
        byte[] bArr;
        int length;
        if (i < 0 || i > i2 || i2 > (length = (bArr = zzavaVar.zza).length) || i > i2 || i2 > length) {
            throw new IndexOutOfBoundsException();
        }
        return new zzava(zzava.zzh(bArr, i, i2 - i));
    }

    @Override // com.google.android.gms.internal.ads.zzauo
    public final zzauo zzc() {
        return new zzaup();
    }
}
