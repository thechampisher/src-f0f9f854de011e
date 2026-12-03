package com.google.android.gms.internal.ads;

import java.io.Serializable;
import java.util.regex.Pattern;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgsc extends zzgrz implements Serializable {
    private final Pattern zza;

    public final String toString() {
        return this.zza.toString();
    }

    @Override // com.google.android.gms.internal.ads.zzgrz
    public final zzgry zza(CharSequence charSequence) {
        return new zzgsb(this.zza.matcher(charSequence));
    }

    zzgsc(Pattern pattern) {
        pattern.getClass();
        this.zza = pattern;
    }
}
