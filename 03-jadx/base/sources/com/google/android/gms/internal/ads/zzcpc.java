package com.google.android.gms.internal.ads;

import android.content.Context;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzcpc implements zzfjd {
    private final zzcoc zza;
    private Context zzb;
    private String zzc;

    /* synthetic */ zzcpc(zzcoc zzcocVar, byte[] bArr) {
        this.zza = zzcocVar;
    }

    @Override // com.google.android.gms.internal.ads.zzfjd
    public final zzfje zza() {
        zzimc.zzc(this.zzb, Context.class);
        return new zzcpd(this.zza, this.zzb, this.zzc);
    }

    @Override // com.google.android.gms.internal.ads.zzfjd
    public final /* synthetic */ zzfjd zzb(String str) {
        this.zzc = str;
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzfjd
    public final /* bridge */ /* synthetic */ zzfjd zzc(Context context) {
        context.getClass();
        this.zzb = context;
        return this;
    }
}
