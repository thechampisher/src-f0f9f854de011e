package com.google.android.gms.internal.ads;

import java.io.IOException;
import java.math.RoundingMode;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
class zzgyg extends zzgyh {
    private volatile zzgyh zza;
    final zzgyc zzb;
    final Character zzc;

    zzgyg(zzgyc zzgycVar, Character ch) {
        this.zzb = zzgycVar;
        boolean z = true;
        if (ch != null) {
            ch.charValue();
            if (zzgycVar.zze('=')) {
                z = false;
            }
        }
        zzgsj.zzf(z, "Padding character %s was already in alphabet", ch);
        this.zzc = ch;
    }

    public final boolean equals(Object obj) {
        if (obj instanceof zzgyg) {
            zzgyg zzgygVar = (zzgyg) obj;
            if (this.zzb.equals(zzgygVar.zzb) && Objects.equals(this.zzc, zzgygVar.zzc)) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        Character ch = this.zzc;
        return Objects.hashCode(ch) ^ this.zzb.hashCode();
    }

    public final String toString() {
        StringBuilder sb = new StringBuilder("BaseEncoding.");
        zzgyc zzgycVar = this.zzb;
        sb.append(zzgycVar);
        if (8 % zzgycVar.zzb != 0) {
            Character ch = this.zzc;
            if (ch == null) {
                sb.append(".omitPadding()");
            } else {
                sb.append(".withPadChar('");
                sb.append(ch);
                sb.append("')");
            }
        }
        return sb.toString();
    }

    @Override // com.google.android.gms.internal.ads.zzgyh
    void zza(Appendable appendable, byte[] bArr, int i, int i2) throws IOException {
        int i3 = 0;
        zzgsj.zzo(0, i2, bArr.length);
        while (i3 < i2) {
            int i4 = this.zzb.zzd;
            zze(appendable, bArr, i3, Math.min(i4, i2 - i3));
            i3 += i4;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzgyh
    int zzb(byte[] bArr, CharSequence charSequence) throws zzgyf {
        int i;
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
        int i2 = 0;
        int i3 = 0;
        while (i2 < charSequenceZzg.length()) {
            long jZzc = 0;
            int i4 = 0;
            int i5 = 0;
            while (true) {
                i = zzgycVar.zzc;
                if (i4 >= i) {
                    break;
                }
                jZzc <<= zzgycVar.zzb;
                if (i2 + i4 < charSequenceZzg.length()) {
                    jZzc |= (long) zzgycVar.zzc(charSequenceZzg.charAt(i5 + i2));
                    i5++;
                }
                i4++;
            }
            int i6 = zzgycVar.zzd;
            int i7 = i5 * zzgycVar.zzb;
            int i8 = (i6 - 1) * 8;
            while (i8 >= (i6 * 8) - i7) {
                bArr[i3] = (byte) ((jZzc >>> i8) & 255);
                i8 -= 8;
                i3++;
            }
            i2 += i;
        }
        return i3;
    }

    zzgyh zzc(zzgyc zzgycVar, Character ch) {
        return new zzgyg(zzgycVar, ch);
    }

    @Override // com.google.android.gms.internal.ads.zzgyh
    final int zzd(int i) {
        zzgyc zzgycVar = this.zzb;
        return zzgycVar.zzc * zzgyz.zzb(i, zzgycVar.zzd, RoundingMode.CEILING);
    }

    final void zze(Appendable appendable, byte[] bArr, int i, int i2) throws IOException {
        zzgsj.zzo(i, i + i2, bArr.length);
        zzgyc zzgycVar = this.zzb;
        int i3 = zzgycVar.zzd;
        int i4 = 0;
        zzgsj.zza(i2 <= i3);
        long j = 0;
        for (int i5 = 0; i5 < i2; i5++) {
            j = (j | ((long) (bArr[i + i5] & 255))) << 8;
        }
        int i6 = (i2 + 1) * 8;
        int i7 = zzgycVar.zzb;
        while (i4 < i2 * 8) {
            appendable.append(zzgycVar.zza(zzgycVar.zza & ((int) (j >>> ((i6 - i7) - i4)))));
            i4 += i7;
        }
        Character ch = this.zzc;
        if (ch != null) {
            while (i4 < i3 * 8) {
                ch.charValue();
                appendable.append('=');
                i4 += i7;
            }
        }
    }

    @Override // com.google.android.gms.internal.ads.zzgyh
    final int zzf(int i) {
        return (int) (((((long) this.zzb.zzb) * ((long) i)) + 7) / 8);
    }

    @Override // com.google.android.gms.internal.ads.zzgyh
    public final zzgyh zzh() {
        return this.zzc == null ? this : zzc(this.zzb, null);
    }

    @Override // com.google.android.gms.internal.ads.zzgyh
    public final zzgyh zzi() {
        zzgyh zzgyhVarZzc = this.zza;
        if (zzgyhVarZzc == null) {
            zzgyc zzgycVar = this.zzb;
            zzgyc zzgycVarZzd = zzgycVar.zzd();
            zzgyhVarZzc = zzgycVarZzd == zzgycVar ? this : zzc(zzgycVarZzd, this.zzc);
            this.zza = zzgyhVarZzc;
        }
        return zzgyhVarZzc;
    }

    zzgyg(String str, String str2, Character ch) {
        this(new zzgyc(str, str2.toCharArray()), ch);
    }

    @Override // com.google.android.gms.internal.ads.zzgyh
    final CharSequence zzg(CharSequence charSequence) {
        charSequence.getClass();
        Character ch = this.zzc;
        if (ch == null) {
            return charSequence;
        }
        ch.charValue();
        int length = charSequence.length();
        do {
            length--;
            if (length < 0) {
                break;
            }
        } while (charSequence.charAt(length) == '=');
        return charSequence.subSequence(0, length + 1);
    }
}
