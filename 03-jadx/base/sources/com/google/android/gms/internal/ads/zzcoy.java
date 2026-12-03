package com.google.android.gms.internal.ads;

import android.content.Context;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzcoy implements zzegn {
    private final zzcoc zza;
    private Context zzb;

    /* synthetic */ zzcoy(zzcoc zzcocVar, byte[] bArr) {
        this.zza = zzcocVar;
    }

    @Override // com.google.android.gms.internal.ads.zzegn
    public final zzego zza() {
        zzimc.zzc(this.zzb, Context.class);
        return new zzcoz(this.zza, this.zzb);
    }

    @Override // com.google.android.gms.internal.ads.zzegn
    public final /* bridge */ /* synthetic */ zzegn zzb(Context context) {
        this.zzb = context;
        return this;
    }
}
