package com.google.android.gms.internal.ads;

import java.util.List;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzbn {
    public static final zzbn zza = new zzbn(zzgvm.zzi());
    private final zzgvm zzb;

    static {
        String str = zzfk.zza;
        Integer.toString(0, 36);
    }

    public zzbn(List list) {
        this.zzb = zzgvm.zzq(list);
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        return this.zzb.equals(((zzbn) obj).zzb);
    }

    public final int hashCode() {
        return this.zzb.hashCode();
    }

    public final zzgvm zza() {
        return this.zzb;
    }

    public final boolean zzb(int i) {
        int i2 = 0;
        while (true) {
            zzgvm zzgvmVar = this.zzb;
            if (i2 >= zzgvmVar.size()) {
                return false;
            }
            zzbm zzbmVar = (zzbm) zzgvmVar.get(i2);
            if (zzbmVar.zzb() && zzbmVar.zzd() == i) {
                return true;
            }
            i2++;
        }
    }
}
