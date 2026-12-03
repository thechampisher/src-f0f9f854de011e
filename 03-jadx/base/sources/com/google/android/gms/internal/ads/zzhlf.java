package com.google.android.gms.internal.ads;

import java.util.Collections;
import java.util.HashMap;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhlf {
    private HashMap zza = new HashMap();

    public final zzhlg zza() {
        if (this.zza == null) {
            throw new IllegalStateException("cannot call build() twice");
        }
        zzhlg zzhlgVar = new zzhlg(Collections.unmodifiableMap(this.zza), null);
        this.zza = null;
        return zzhlgVar;
    }
}
