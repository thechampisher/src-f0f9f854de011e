package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcyy implements com.google.android.gms.ads.internal.client.zza {
    private final zzczc zza;
    private final zzfkd zzb;

    zzcyy(zzczc zzczcVar, zzfkd zzfkdVar) {
        this.zza = zzczcVar;
        this.zzb = zzfkdVar;
    }

    @Override // com.google.android.gms.ads.internal.client.zza
    public final void onAdClicked() {
        this.zza.zza(this.zzb.zzg);
    }
}
