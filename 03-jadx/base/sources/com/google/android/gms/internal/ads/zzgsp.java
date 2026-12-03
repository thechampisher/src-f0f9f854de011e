package com.google.android.gms.internal.ads;

import com.google.firebase.analytics.FirebaseAnalytics;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgsp extends zzgsw {
    final /* synthetic */ zzgrx zza;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    zzgsp(zzgsy zzgsyVar, CharSequence charSequence, zzgrx zzgrxVar) {
        super(zzgsyVar, charSequence);
        this.zza = zzgrxVar;
    }

    @Override // com.google.android.gms.internal.ads.zzgsw
    final int zzc(int i) {
        CharSequence charSequence = this.zzb;
        int length = charSequence.length();
        zzgsj.zzn(i, length, FirebaseAnalytics.Param.INDEX);
        while (i < length) {
            if (this.zza.zzb(charSequence.charAt(i))) {
                return i;
            }
            i++;
        }
        return -1;
    }

    @Override // com.google.android.gms.internal.ads.zzgsw
    final int zzd(int i) {
        return i + 1;
    }
}
