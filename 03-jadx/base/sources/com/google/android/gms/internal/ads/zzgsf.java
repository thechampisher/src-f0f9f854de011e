package com.google.android.gms.internal.ads;

import java.util.Arrays;
import kotlinx.serialization.json.internal.AbstractJsonLexerKt;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzgsf {
    private final String zza;
    private final zzgse zzb;
    private zzgse zzc;

    public final String toString() {
        StringBuilder sb = new StringBuilder(32);
        sb.append(this.zza);
        sb.append(AbstractJsonLexerKt.BEGIN_OBJ);
        zzgse zzgseVar = this.zzb.zzb;
        String str = "";
        while (zzgseVar != null) {
            Object obj = zzgseVar.zza;
            sb.append(str);
            if (obj == null || !obj.getClass().isArray()) {
                sb.append(obj);
            } else {
                String strDeepToString = Arrays.deepToString(new Object[]{obj});
                sb.append((CharSequence) strDeepToString, 1, strDeepToString.length() - 1);
            }
            zzgseVar = zzgseVar.zzb;
            str = ", ";
        }
        sb.append(AbstractJsonLexerKt.END_OBJ);
        return sb.toString();
    }

    public final zzgsf zza(Object obj) {
        zzgse zzgseVar = new zzgse();
        this.zzc.zzb = zzgseVar;
        this.zzc = zzgseVar;
        zzgseVar.zza = obj;
        return this;
    }

    /* synthetic */ zzgsf(String str, byte[] bArr) {
        zzgse zzgseVar = new zzgse();
        this.zzb = zzgseVar;
        this.zzc = zzgseVar;
        str.getClass();
        this.zza = str;
    }
}
