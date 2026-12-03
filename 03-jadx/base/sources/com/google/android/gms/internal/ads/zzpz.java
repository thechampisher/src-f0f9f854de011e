package com.google.android.gms.internal.ads;

import android.media.AudioFormat;
import android.media.AudioTrack;
import android.os.Build;
import java.util.Objects;
import java.util.Set;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzpz {
    public static final zzpz zza;
    public final int zzb;
    public final int zzc;
    private final zzgvw zzd;

    static {
        zzpz zzpzVar;
        if (Build.VERSION.SDK_INT >= 33) {
            zzgvv zzgvvVar = new zzgvv();
            for (int i = 1; i <= 10; i++) {
                zzgvvVar.zzf(Integer.valueOf(zzfk.zzB(i)));
            }
            zzpzVar = new zzpz(2, zzgvvVar.zzi());
        } else {
            zzpzVar = new zzpz(2, 10);
        }
        zza = zzpzVar;
    }

    public zzpz(int i, int i2) {
        this.zzb = i;
        this.zzc = i2;
        this.zzd = null;
    }

    public zzpz(int i, Set set) {
        this.zzb = i;
        zzgvw zzgvwVarZzo = zzgvw.zzo(set);
        this.zzd = zzgvwVarZzo;
        zzgya it = zzgvwVarZzo.iterator();
        int iMax = 0;
        while (it.hasNext()) {
            iMax = Math.max(iMax, Integer.bitCount(((Integer) it.next()).intValue()));
        }
        this.zzc = iMax;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof zzpz)) {
            return false;
        }
        zzpz zzpzVar = (zzpz) obj;
        return this.zzb == zzpzVar.zzb && this.zzc == zzpzVar.zzc && Objects.equals(this.zzd, zzpzVar.zzd);
    }

    public final int hashCode() {
        zzgvw zzgvwVar = this.zzd;
        return (((this.zzb * 31) + this.zzc) * 31) + (zzgvwVar == null ? 0 : zzgvwVar.hashCode());
    }

    public final String toString() {
        String strValueOf = String.valueOf(this.zzd);
        int i = this.zzb;
        int length = String.valueOf(i).length();
        int i2 = this.zzc;
        StringBuilder sb = new StringBuilder(length + 38 + String.valueOf(i2).length() + 15 + String.valueOf(strValueOf).length() + 1);
        sb.append("AudioProfile[format=");
        sb.append(i);
        sb.append(", maxChannelCount=");
        sb.append(i2);
        sb.append(", channelMasks=");
        sb.append(strValueOf);
        sb.append("]");
        return sb.toString();
    }

    public final boolean zza(int i) {
        zzgvw zzgvwVar = this.zzd;
        if (zzgvwVar == null) {
            return i <= this.zzc;
        }
        int iZzB = zzfk.zzB(i);
        if (iZzB == 0) {
            return false;
        }
        return zzgvwVar.contains(Integer.valueOf(iZzB));
    }

    public final int zzb(int i, zzd zzdVar) {
        if (this.zzd != null) {
            return this.zzc;
        }
        if (Build.VERSION.SDK_INT < 29) {
            Integer num = (Integer) zzqa.zzb.getOrDefault(Integer.valueOf(this.zzb), 0);
            num.getClass();
            return num.intValue();
        }
        int i2 = this.zzb;
        for (int i3 = 10; i3 > 0; i3--) {
            int iZzB = zzfk.zzB(i3);
            if (iZzB != 0 && AudioTrack.isDirectPlaybackSupported(new AudioFormat.Builder().setEncoding(i2).setSampleRate(i).setChannelMask(iZzB).build(), zzdVar.zza())) {
                return i3;
            }
        }
        return 0;
    }
}
