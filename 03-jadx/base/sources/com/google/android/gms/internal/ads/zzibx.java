package com.google.android.gms.internal.ads;

import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.charset.Charset;
import java.util.Arrays;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzibx extends zzibw {
    private final byte[] zzb;

    zzibx(byte[] bArr) {
        super(null);
        bArr.getClass();
        this.zzb = bArr;
    }

    @Override // com.google.android.gms.internal.ads.zzibz
    final byte zza(int i) {
        return this.zzb[i];
    }

    @Override // com.google.android.gms.internal.ads.zzibz
    public final int zzb() {
        return this.zzb.length;
    }

    @Override // com.google.android.gms.internal.ads.zzibz
    public final zzibz zzc(int i, int i2) {
        byte[] bArr = this.zzb;
        int iZzC = zzC(i, i2, bArr.length);
        return iZzC == 0 ? zzibz.zza : new zzibt(bArr, i, iZzC);
    }

    @Override // com.google.android.gms.internal.ads.zzibz
    protected final void zzd(byte[] bArr, int i, int i2, int i3) {
        System.arraycopy(this.zzb, i, bArr, i2, i3);
    }

    @Override // com.google.android.gms.internal.ads.zzibz
    public final ByteBuffer zze() {
        return ByteBuffer.wrap(this.zzb).asReadOnlyBuffer();
    }

    @Override // com.google.android.gms.internal.ads.zzibz
    final void zzf(zzibq zzibqVar) throws IOException {
        byte[] bArr = this.zzb;
        zzibqVar.zza(bArr, 0, bArr.length);
    }

    @Override // com.google.android.gms.internal.ads.zzibz
    protected final String zzg(Charset charset) {
        return new String(this.zzb, charset);
    }

    @Override // com.google.android.gms.internal.ads.zzibz
    public final boolean zzh() {
        return zzigf.zza(this.zzb);
    }

    @Override // com.google.android.gms.internal.ads.zzibz
    protected final boolean zzi(zzibz zzibzVar) {
        if (zzibzVar instanceof zzibx) {
            return Arrays.equals(this.zzb, ((zzibx) zzibzVar).zzb);
        }
        return zzibzVar instanceof zzibt ? zzj(zzibzVar, 0, this.zzb.length) : zzibzVar.zzi(this);
    }

    @Override // com.google.android.gms.internal.ads.zzibw
    final boolean zzj(zzibz zzibzVar, int i, int i2) {
        if (i2 > zzibzVar.zzb()) {
            byte[] bArr = this.zzb;
            int length = String.valueOf(i2).length();
            int length2 = bArr.length;
            StringBuilder sb = new StringBuilder(length + 18 + String.valueOf(length2).length());
            sb.append("Length too large: ");
            sb.append(i2);
            sb.append(length2);
            throw new IllegalArgumentException(sb.toString());
        }
        int i3 = i + i2;
        if (i3 <= zzibzVar.zzb()) {
            if (zzibzVar instanceof zzibx) {
                return zzibz.zzD(this.zzb, 0, ((zzibx) zzibzVar).zzb, i, i2);
            }
            if (!(zzibzVar instanceof zzibt)) {
                return zzibzVar.zzc(i, i3).equals(zzc(0, i2));
            }
            zzibt zzibtVar = (zzibt) zzibzVar;
            return zzibz.zzD(this.zzb, 0, zzibtVar.zzm(), zzibtVar.zzn() + i, i2);
        }
        int iZzb = zzibzVar.zzb();
        int length3 = String.valueOf(i).length();
        StringBuilder sb2 = new StringBuilder(length3 + 24 + String.valueOf(i2).length() + 2 + String.valueOf(iZzb).length());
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
        return zzidq.zzc(i, this.zzb, i2, i3);
    }

    @Override // com.google.android.gms.internal.ads.zzibz
    public final zzicd zzl() {
        byte[] bArr = this.zzb;
        return zzicd.zzI(bArr, 0, bArr.length, true);
    }

    final /* synthetic */ byte[] zzm() {
        return this.zzb;
    }
}
