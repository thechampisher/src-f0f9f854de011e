package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import java.util.concurrent.CopyOnWriteArrayList;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhdc {
    private static final CopyOnWriteArrayList zza = new CopyOnWriteArrayList();

    public static zzhdb zza(String str) throws GeneralSecurityException {
        for (zzhdb zzhdbVar : zza) {
            if (zzhdbVar.zza()) {
                return zzhdbVar;
            }
        }
        String.valueOf(str);
        throw new GeneralSecurityException("No KMS client does support: ".concat(String.valueOf(str)));
    }
}
