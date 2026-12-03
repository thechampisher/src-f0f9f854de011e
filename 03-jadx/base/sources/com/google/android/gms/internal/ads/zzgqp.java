package com.google.android.gms.internal.ads;

import android.os.Bundle;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgqp extends zzgpn {
    final /* synthetic */ zzgqr zza;
    private final zzgqw zzb;

    zzgqp(zzgqr zzgqrVar, zzgqw zzgqwVar) {
        Objects.requireNonNull(zzgqrVar);
        this.zza = zzgqrVar;
        this.zzb = zzgqwVar;
    }

    @Override // com.google.android.gms.internal.ads.zzgpo
    public final void zzb(Bundle bundle) {
        int i = bundle.getInt("statusCode", 8150);
        String string = bundle.getString("sessionToken");
        int i2 = bundle.getInt("uiMode", 0);
        zzgqu zzgquVarZzd = zzgqv.zzd();
        zzgquVarZzd.zza(i);
        if (string != null) {
            zzgquVarZzd.zzb(string);
        }
        zzgquVarZzd.zzc(i2);
        this.zzb.zza(zzgquVarZzd.zzd());
        if (i == 8157) {
            this.zza.zzd();
        }
    }
}
