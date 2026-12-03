package com.google.android.gms.internal.ads;

import java.io.IOException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgyd extends zzgyg {
    final char[] zza;

    private zzgyd(zzgyc zzgycVar) {
        super(zzgycVar, null);
        this.zza = new char[512];
        zzgsj.zza(zzgycVar.zzf().length == 16);
        for (int i = 0; i < 256; i++) {
            this.zza[i] = zzgycVar.zza(i >>> 4);
            this.zza[i | 256] = zzgycVar.zza(i & 15);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzgyg, com.google.android.gms.internal.ads.zzgyh
    final void zza(Appendable appendable, byte[] bArr, int i, int i2) throws IOException {
        zzgsj.zzo(0, i2, bArr.length);
        for (int i3 = 0; i3 < i2; i3++) {
            int i4 = bArr[i3] & 255;
            char[] cArr = this.zza;
            appendable.append(cArr[i4]);
            appendable.append(cArr[i4 | 256]);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzgyg, com.google.android.gms.internal.ads.zzgyh
    final int zzb(byte[] bArr, CharSequence charSequence) throws zzgyf {
        if (charSequence.length() % 2 == 1) {
            int length = charSequence.length();
            StringBuilder sb = new StringBuilder(String.valueOf(length).length() + 21);
            sb.append("Invalid input length ");
            sb.append(length);
            throw new zzgyf(sb.toString());
        }
        int i = 0;
        int i2 = 0;
        while (i < charSequence.length()) {
            zzgyc zzgycVar = this.zzb;
            bArr[i2] = (byte) (zzgycVar.zzc(charSequence.charAt(i + 1)) | (zzgycVar.zzc(charSequence.charAt(i)) << 4));
            i += 2;
            i2++;
        }
        return i2;
    }

    @Override // com.google.android.gms.internal.ads.zzgyg
    final zzgyh zzc(zzgyc zzgycVar, Character ch) {
        return new zzgyd(zzgycVar);
    }

    zzgyd(String str, String str2) {
        this(new zzgyc("base16()", "0123456789ABCDEF".toCharArray()));
    }
}
