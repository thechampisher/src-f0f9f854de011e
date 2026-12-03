package com.google.android.gms.internal.ads;

import java.io.File;
import java.security.GeneralSecurityException;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzazp implements zzfxx {
    final /* synthetic */ zzfwc zza;

    zzazp(zzazr zzazrVar, zzfwc zzfwcVar) {
        this.zza = zzfwcVar;
        Objects.requireNonNull(zzazrVar);
    }

    @Override // com.google.android.gms.internal.ads.zzfxx
    public final boolean zza(File file) {
        try {
            return this.zza.zza(file);
        } catch (GeneralSecurityException unused) {
            return false;
        }
    }
}
