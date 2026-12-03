package com.google.android.gms.internal.ads;

import android.content.Context;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzcog implements zzfel {
    private final zzcoc zza;
    private Context zzb;
    private String zzc;

    /* synthetic */ zzcog(zzcoc zzcocVar, byte[] bArr) {
        this.zza = zzcocVar;
    }

    @Override // com.google.android.gms.internal.ads.zzfel
    public final zzfem zza() {
        zzimc.zzc(this.zzb, Context.class);
        zzimc.zzc(this.zzc, String.class);
        return new zzcoh(this.zza, this.zzb, this.zzc);
    }

    @Override // com.google.android.gms.internal.ads.zzfel
    public final /* bridge */ /* synthetic */ zzfel zzb(String str) {
        str.getClass();
        this.zzc = str;
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzfel
    public final /* bridge */ /* synthetic */ zzfel zzc(Context context) {
        context.getClass();
        this.zzb = context;
        return this;
    }
}
