package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import javax.annotation.Nullable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzhks extends zzhku {
    final /* synthetic */ zzhkt zza;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    zzhks(zzhzy zzhzyVar, Class cls, zzhkt zzhktVar) {
        super(zzhzyVar, cls, null);
        this.zza = zzhktVar;
    }

    @Override // com.google.android.gms.internal.ads.zzhku
    public final zzhco zza(zzhmv zzhmvVar, @Nullable zzhdi zzhdiVar) throws GeneralSecurityException {
        return this.zza.zza(zzhmvVar, zzhdiVar);
    }
}
