package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import kotlinx.serialization.json.internal.AbstractJsonLexerKt;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhcr {
    static final zzhru zza(zzhde zzhdeVar) {
        try {
            return ((zzhmr) zzhlv.zza().zzk(null, zzhmr.class)).zzc();
        } catch (GeneralSecurityException e) {
            throw new zzhnb("Parsing parameters failed in getProto(). You probably want to call some Tink register function for ".concat(AbstractJsonLexerKt.NULL), e);
        }
    }

    public static final zzhde zzb(zzhde zzhdeVar) throws GeneralSecurityException {
        return zzhdeVar != null ? zzhdeVar : zzhdk.zzb(zza(null).zzaN());
    }
}
