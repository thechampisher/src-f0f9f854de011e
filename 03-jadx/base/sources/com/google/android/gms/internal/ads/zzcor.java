package com.google.android.gms.internal.ads;

import android.content.Context;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzcor implements zzeah {
    private final zzcoc zza;
    private Context zzb;
    private zzbpv zzc;

    /* synthetic */ zzcor(zzcoc zzcocVar, byte[] bArr) {
        this.zza = zzcocVar;
    }

    @Override // com.google.android.gms.internal.ads.zzeah
    public final zzeai zza() {
        zzimc.zzc(this.zzb, Context.class);
        zzimc.zzc(this.zzc, zzbpv.class);
        return new zzcos(this.zza, this.zzb, this.zzc);
    }

    @Override // com.google.android.gms.internal.ads.zzeah
    public final /* bridge */ /* synthetic */ zzeah zzb(zzbpv zzbpvVar) {
        zzbpvVar.getClass();
        this.zzc = zzbpvVar;
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzeah
    public final /* bridge */ /* synthetic */ zzeah zzc(Context context) {
        context.getClass();
        this.zzb = context;
        return this;
    }
}
