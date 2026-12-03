package com.google.android.gms.internal.ads;

import java.io.IOException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public class zziaf {
    @Deprecated
    public zziaf() {
    }

    public final String toString() {
        try {
            StringBuilder sb = new StringBuilder();
            zzibe zzibeVar = new zzibe(zziaz.zza(sb));
            zzibeVar.zza(zziak.LENIENT);
            zziba.zza.zza(zzibeVar, this);
            return sb.toString();
        } catch (IOException e) {
            throw new AssertionError(e);
        }
    }

    public String zzd() {
        throw new UnsupportedOperationException(getClass().getSimpleName());
    }

    public final zziah zze() {
        if (this instanceof zziah) {
            return (zziah) this;
        }
        throw new IllegalStateException("Not a JSON Object: ".concat(toString()));
    }

    public final zziae zzf() {
        if (this instanceof zziae) {
            return (zziae) this;
        }
        throw new IllegalStateException("Not a JSON Array: ".concat(toString()));
    }

    public final zziaj zzg() {
        if (this instanceof zziaj) {
            return (zziaj) this;
        }
        throw new IllegalStateException("Not a JSON Primitive: ".concat(toString()));
    }
}
