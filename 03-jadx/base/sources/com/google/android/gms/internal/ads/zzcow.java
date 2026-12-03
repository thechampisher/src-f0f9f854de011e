package com.google.android.gms.internal.ads;

import android.content.Context;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzcow implements zzfhp {
    private final zzcoc zza;
    private Context zzb;
    private String zzc;
    private com.google.android.gms.ads.internal.client.zzr zzd;

    /* synthetic */ zzcow(zzcoc zzcocVar, byte[] bArr) {
        this.zza = zzcocVar;
    }

    @Override // com.google.android.gms.internal.ads.zzfhp
    public final zzfhq zza() {
        zzimc.zzc(this.zzb, Context.class);
        zzimc.zzc(this.zzc, String.class);
        zzimc.zzc(this.zzd, com.google.android.gms.ads.internal.client.zzr.class);
        return new zzcox(this.zza, this.zzb, this.zzc, this.zzd);
    }

    @Override // com.google.android.gms.internal.ads.zzfhp
    public final /* bridge */ /* synthetic */ zzfhp zzb(com.google.android.gms.ads.internal.client.zzr zzrVar) {
        zzrVar.getClass();
        this.zzd = zzrVar;
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzfhp
    public final /* bridge */ /* synthetic */ zzfhp zzc(String str) {
        str.getClass();
        this.zzc = str;
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzfhp
    public final /* bridge */ /* synthetic */ zzfhp zzd(Context context) {
        context.getClass();
        this.zzb = context;
        return this;
    }
}
