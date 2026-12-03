package com.google.android.gms.internal.mlkit_translate;

import com.google.android.gms.common.internal.Objects;

/* JADX INFO: compiled from: com.google.mlkit:translate@@17.0.3 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzpg {
    private final zzpc zza;
    private final zzpe zzb = null;
    private final zzpe zzc = null;
    private final Boolean zzd = null;

    /* synthetic */ zzpg(zzpd zzpdVar, zzpf zzpfVar) {
        this.zza = zzpdVar.zza;
    }

    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof zzpg)) {
            return false;
        }
        zzpg zzpgVar = (zzpg) obj;
        if (Objects.equal(this.zza, zzpgVar.zza)) {
            zzpe zzpeVar = zzpgVar.zzb;
            if (Objects.equal(null, null)) {
                zzpe zzpeVar2 = zzpgVar.zzc;
                if (Objects.equal(null, null)) {
                    Boolean bool = zzpgVar.zzd;
                    if (Objects.equal(null, null)) {
                        return true;
                    }
                }
            }
        }
        return false;
    }

    public final int hashCode() {
        return Objects.hashCode(this.zza, null, null, null);
    }

    public final zzpc zza() {
        return this.zza;
    }
}
