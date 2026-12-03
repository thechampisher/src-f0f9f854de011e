package com.google.android.gms.internal.ads;

import java.util.List;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzwd implements zzyn {
    private final zzgvm zza;
    private long zzb;

    public zzwd(List list, List list2) {
        int i = zzgvm.zzd;
        zzgvj zzgvjVar = new zzgvj();
        zzgsj.zza(list.size() == list2.size());
        for (int i2 = 0; i2 < list.size(); i2++) {
            zzgvjVar.zzf(new zzwc((zzyn) list.get(i2), (List) list2.get(i2)));
        }
        this.zza = zzgvjVar.zzi();
        this.zzb = -9223372036854775807L;
    }

    @Override // com.google.android.gms.internal.ads.zzyn
    public final void zzg(long j) {
        int i = 0;
        while (true) {
            zzgvm zzgvmVar = this.zza;
            if (i >= zzgvmVar.size()) {
                return;
            }
            ((zzwc) zzgvmVar.get(i)).zzg(j);
            i++;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzyn
    public final long zzi() {
        int i = 0;
        long jMin = Long.MAX_VALUE;
        long jMin2 = Long.MAX_VALUE;
        while (true) {
            zzgvm zzgvmVar = this.zza;
            if (i >= zzgvmVar.size()) {
                break;
            }
            zzwc zzwcVar = (zzwc) zzgvmVar.get(i);
            long jZzi = zzwcVar.zzi();
            if ((zzwcVar.zza().contains(1) || zzwcVar.zza().contains(2) || zzwcVar.zza().contains(4)) && jZzi != Long.MIN_VALUE) {
                jMin = Math.min(jMin, jZzi);
            }
            if (jZzi != Long.MIN_VALUE) {
                jMin2 = Math.min(jMin2, jZzi);
            }
            i++;
        }
        if (jMin != Long.MAX_VALUE) {
            this.zzb = jMin;
            return jMin;
        }
        if (jMin2 == Long.MAX_VALUE) {
            return Long.MIN_VALUE;
        }
        long j = this.zzb;
        return j != -9223372036854775807L ? j : jMin2;
    }

    @Override // com.google.android.gms.internal.ads.zzyn
    public final long zzl() {
        int i = 0;
        long jMin = Long.MAX_VALUE;
        while (true) {
            zzgvm zzgvmVar = this.zza;
            if (i >= zzgvmVar.size()) {
                break;
            }
            long jZzl = ((zzwc) zzgvmVar.get(i)).zzl();
            if (jZzl != Long.MIN_VALUE) {
                jMin = Math.min(jMin, jZzl);
            }
            i++;
        }
        if (jMin == Long.MAX_VALUE) {
            return Long.MIN_VALUE;
        }
        return jMin;
    }

    @Override // com.google.android.gms.internal.ads.zzyn
    public final boolean zzm(zzlt zzltVar) {
        boolean zZzm;
        boolean z = false;
        do {
            long jZzl = zzl();
            if (jZzl == Long.MIN_VALUE) {
                break;
            }
            int i = 0;
            zZzm = false;
            while (true) {
                zzgvm zzgvmVar = this.zza;
                if (i >= zzgvmVar.size()) {
                    break;
                }
                long jZzl2 = ((zzwc) zzgvmVar.get(i)).zzl();
                boolean z2 = jZzl2 != Long.MIN_VALUE && jZzl2 <= zzltVar.zza;
                if (jZzl2 == jZzl || z2) {
                    zZzm |= ((zzwc) zzgvmVar.get(i)).zzm(zzltVar);
                }
                i++;
            }
            z |= zZzm;
        } while (zZzm);
        return z;
    }

    @Override // com.google.android.gms.internal.ads.zzyn
    public final boolean zzn() {
        int i = 0;
        while (true) {
            zzgvm zzgvmVar = this.zza;
            if (i >= zzgvmVar.size()) {
                return false;
            }
            if (((zzwc) zzgvmVar.get(i)).zzn()) {
                return true;
            }
            i++;
        }
    }
}
