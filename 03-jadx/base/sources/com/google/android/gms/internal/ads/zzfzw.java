package com.google.android.gms.internal.ads;

import java.util.Collections;
import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfzw extends zzicx implements zziep {
    private zzfzw() {
        throw null;
    }

    /* synthetic */ zzfzw(byte[] bArr) {
        super(zzfzy.zzb);
    }

    public final zzfzw zza(String str) {
        str.getClass();
        zzbg();
        ((zzfzy) this.zza).zze().remove(str);
        return this;
    }

    public final Map zzb() {
        return Collections.unmodifiableMap(((zzfzy) this.zza).zzb());
    }

    public final zzfzw zzc(String str, zzfzu zzfzuVar) {
        str.getClass();
        zzfzuVar.getClass();
        zzbg();
        ((zzfzy) this.zza).zze().put(str, zzfzuVar);
        return this;
    }
}
