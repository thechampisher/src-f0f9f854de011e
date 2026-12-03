package com.google.android.gms.internal.ads;

import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.charset.Charset;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzibt extends zzibw {
    private final byte[] zzb;
    private final int zzc;
    private final int zzd;

    zzibt(byte[] bArr, int i, int i2) {
        super(null);
        zzC(i, i + i2, bArr.length);
        this.zzb = bArr;
        this.zzc = i;
        this.zzd = i2;
    }

    @Override // com.google.android.gms.internal.ads.zzibz
    final byte zza(int i) {
        return this.zzb[this.zzc + i];
    }

    @Override // com.google.android.gms.internal.ads.zzibz
    public final int zzb() {
        return this.zzd;
    }

    @Override // com.google.android.gms.internal.ads.zzibz
    public final zzibz zzc(int i, int i2) {
        int iZzC = zzC(i, i2, this.zzd);
        return iZzC == 0 ? zzibz.zza : new zzibt(this.zzb, this.zzc + i, iZzC);
    }

    @Override // com.google.android.gms.internal.ads.zzibz
    protected final void zzd(byte[] bArr, int i, int i2, int i3) {
        System.arraycopy(this.zzb, this.zzc + i, bArr, i2, i3);
    }

    @Override // com.google.android.gms.internal.ads.zzibz
    public final ByteBuffer zze() {
        return ByteBuffer.wrap(this.zzb, this.zzc, this.zzd).asReadOnlyBuffer();
    }

    @Override // com.google.android.gms.internal.ads.zzibz
    final void zzf(zzibq zzibqVar) throws IOException {
        zzibqVar.zza(this.zzb, this.zzc, this.zzd);
    }

    @Override // com.google.android.gms.internal.ads.zzibz
    protected final String zzg(Charset charset) {
        return new String(this.zzb, this.zzc, this.zzd, charset);
    }

    @Override // com.google.android.gms.internal.ads.zzibz
    public final boolean zzh() {
        byte[] bArr = this.zzb;
        int i = this.zzc;
        return zzigf.zzb(bArr, i, this.zzd + i);
    }

    @Override // com.google.android.gms.internal.ads.zzibz
    protected final boolean zzi(zzibz zzibzVar) {
        return ((zzibzVar instanceof zzibx) || (zzibzVar instanceof zzibt)) ? zzj(zzibzVar, 0, this.zzd) : zzibzVar.zzi(this);
    }

    @Override // com.google.android.gms.internal.ads.zzibw
    final boolean zzj(zzibz zzibzVar, int i, int i2) {
        if (i2 > zzibzVar.zzb()) {
            int i3 = this.zzd;
            StringBuilder sb = new StringBuilder(String.valueOf(i2).length() + 18 + String.valueOf(i3).length());
            sb.append("Length too large: ");
            sb.append(i2);
            sb.append(i3);
            throw new IllegalArgumentException(sb.toString());
        }
        int i4 = i + i2;
        if (i4 <= zzibzVar.zzb()) {
            if (zzibzVar instanceof zzibx) {
                return zzibz.zzD(this.zzb, this.zzc, ((zzibx) zzibzVar).zzm(), i, i2);
            }
            if (zzibzVar instanceof zzibt) {
                zzibt zzibtVar = (zzibt) zzibzVar;
                return zzibz.zzD(this.zzb, this.zzc, zzibtVar.zzb, zzibtVar.zzc + i, i2);
            }
            zzibz zzibzVarZzc = zzibzVar.zzc(i, i4);
            int i5 = this.zzc;
            return zzibzVarZzc.equals(zzc(i5, i2 + i5));
        }
        int iZzb = zzibzVar.zzb();
        int length = String.valueOf(i).length();
        StringBuilder sb2 = new StringBuilder(length + 24 + String.valueOf(i2).length() + 2 + String.valueOf(iZzb).length());
        sb2.append("Ran off end of other: ");
        sb2.append(i);
        sb2.append(", ");
        sb2.append(i2);
        sb2.append(", ");
        sb2.append(iZzb);
        throw new IllegalArgumentException(sb2.toString());
    }

    @Override // com.google.android.gms.internal.ads.zzibz
    protected final int zzk(int i, int i2, int i3) {
        return zzidq.zzc(i, this.zzb, this.zzc + i2, i3);
    }

    @Override // com.google.android.gms.internal.ads.zzibz
    public final zzicd zzl() {
        return zzicd.zzI(this.zzb, this.zzc, this.zzd, true);
    }

    final /* synthetic */ byte[] zzm() {
        return this.zzb;
    }

    final /* synthetic */ int zzn() {
        return this.zzc;
    }
}
