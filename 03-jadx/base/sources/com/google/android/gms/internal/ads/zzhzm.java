package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import java.util.Objects;
import javax.crypto.Mac;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzhzm extends ThreadLocal {
    final /* synthetic */ zzhzn zza;

    zzhzm(zzhzn zzhznVar) {
        Objects.requireNonNull(zzhznVar);
        this.zza = zzhznVar;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // java.lang.ThreadLocal
    /* JADX INFO: renamed from: zza, reason: merged with bridge method [inline-methods] */
    public final Mac initialValue() {
        try {
            zzhyy zzhyyVar = zzhyy.zzb;
            zzhzn zzhznVar = this.zza;
            Mac mac = (Mac) zzhyyVar.zzb(zzhznVar.zzb());
            mac.init(zzhznVar.zzc());
            return mac;
        } catch (GeneralSecurityException e) {
            throw new IllegalStateException(e);
        }
    }
}
