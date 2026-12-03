package com.google.android.gms.internal.ads;

import java.io.IOException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgye extends zzgyg {
    private zzgye(zzgyc zzgycVar, Character ch) {
        super(zzgycVar, ch);
        zzgsj.zza(zzgycVar.zzf().length == 64);
    }

    @Override // com.google.android.gms.internal.ads.zzgyg, com.google.android.gms.internal.ads.zzgyh
    final void zza(Appendable appendable, byte[] bArr, int i, int i2) throws IOException {
        int i3 = 0;
        zzgsj.zzo(0, i2, bArr.length);
        for (int i4 = i2; i4 >= 3; i4 -= 3) {
            int i5 = bArr[i3] & 255;
            int i6 = bArr[i3 + 1] & 255;
            int i7 = bArr[i3 + 2] & 255;
            zzgyc zzgycVar = this.zzb;
            int i8 = (i6 << 8) | (i5 << 16) | i7;
            appendable.append(zzgycVar.zza(i8 >>> 18));
            appendable.append(zzgycVar.zza((i8 >>> 12) & 63));
            appendable.append(zzgycVar.zza((i8 >>> 6) & 63));
            appendable.append(zzgycVar.zza(i8 & 63));
            i3 += 3;
        }
        if (i3 < i2) {
            zze(appendable, bArr, i3, i2 - i3);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzgyg, com.google.android.gms.internal.ads.zzgyh
    final int zzb(byte[] bArr, CharSequence charSequence) throws zzgyf {
        CharSequence charSequenceZzg = zzg(charSequence);
        int length = charSequenceZzg.length();
        zzgyc zzgycVar = this.zzb;
        if (!zzgycVar.zzb(length)) {
            int length2 = charSequenceZzg.length();
            StringBuilder sb = new StringBuilder(String.valueOf(length2).length() + 21);
            sb.append("Invalid input length ");
            sb.append(length2);
            throw new zzgyf(sb.toString());
        }
        int i = 0;
        int i2 = 0;
        while (i < charSequenceZzg.length()) {
            int i3 = i2 + 1;
            int iZzc = (zzgycVar.zzc(charSequenceZzg.charAt(i + 1)) << 12) | (zzgycVar.zzc(charSequenceZzg.charAt(i)) << 18);
            bArr[i2] = (byte) (iZzc >>> 16);
            int i4 = i + 2;
            if (i4 < charSequenceZzg.length()) {
                int i5 = i + 3;
                int iZzc2 = iZzc | (zzgycVar.zzc(charSequenceZzg.charAt(i4)) << 6);
                int i6 = i2 + 2;
                bArr[i3] = (byte) ((iZzc2 >>> 8) & 255);
                if (i5 < charSequenceZzg.length()) {
                    i += 4;
                    i2 += 3;
                    bArr[i6] = (byte) ((iZzc2 | zzgycVar.zzc(charSequenceZzg.charAt(i5))) & 255);
                } else {
                    i2 = i6;
                    i = i5;
                }
            } else {
                i = i4;
                i2 = i3;
            }
        }
        return i2;
    }

    @Override // com.google.android.gms.internal.ads.zzgyg
    final zzgyh zzc(zzgyc zzgycVar, Character ch) {
        return new zzgye(zzgycVar, ch);
    }

    zzgye(String str, String str2, Character ch) {
        this(new zzgyc(str, str2.toCharArray()), ch);
    }
}
