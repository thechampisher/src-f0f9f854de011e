package com.google.android.gms.internal.ads;

import java.util.regex.Matcher;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgsq extends zzgsw {
    final /* synthetic */ zzgry zza;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    zzgsq(zzgsy zzgsyVar, CharSequence charSequence, zzgry zzgryVar) {
        super(zzgsyVar, charSequence);
        this.zza = zzgryVar;
    }

    @Override // com.google.android.gms.internal.ads.zzgsw
    public final int zzc(int i) {
        Matcher matcher = ((zzgsb) this.zza).zza;
        if (matcher.find(i)) {
            return matcher.start();
        }
        return -1;
    }

    @Override // com.google.android.gms.internal.ads.zzgsw
    public final int zzd(int i) {
        return ((zzgsb) this.zza).zza.end();
    }
}
