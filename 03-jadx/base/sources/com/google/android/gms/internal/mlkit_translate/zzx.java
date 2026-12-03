package com.google.android.gms.internal.mlkit_translate;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.mlkit:translate@@17.0.3 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzx extends zzn {
    public zzx() {
        super(4);
    }

    public final zzx zzc(Object obj) {
        obj.getClass();
        super.zza(obj);
        return this;
    }

    public final zzy zzd() {
        int i = this.zzb;
        if (i == 0) {
            return zzah.zza;
        }
        if (i == 1) {
            return new zzaj(Objects.requireNonNull(this.zza[0]));
        }
        zzy zzyVarZzl = zzy.zzl(i, this.zza);
        this.zzb = zzyVarZzl.size();
        this.zzc = true;
        return zzyVarZzl;
    }
}
