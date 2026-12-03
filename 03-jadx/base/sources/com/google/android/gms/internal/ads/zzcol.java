package com.google.android.gms.internal.ads;

import android.content.Context;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzcol implements zzffz {
    private final zzcoc zza;
    private Context zzb;
    private String zzc;
    private com.google.android.gms.ads.internal.client.zzr zzd;

    /* synthetic */ zzcol(zzcoc zzcocVar, byte[] bArr) {
        this.zza = zzcocVar;
    }

    @Override // com.google.android.gms.internal.ads.zzffz
    public final zzfga zza() {
        zzimc.zzc(this.zzb, Context.class);
        zzimc.zzc(this.zzc, String.class);
        zzimc.zzc(this.zzd, com.google.android.gms.ads.internal.client.zzr.class);
        return new zzcom(this.zza, this.zzb, this.zzc, this.zzd);
    }

    @Override // com.google.android.gms.internal.ads.zzffz
    public final /* bridge */ /* synthetic */ zzffz zzb(com.google.android.gms.ads.internal.client.zzr zzrVar) {
        zzrVar.getClass();
        this.zzd = zzrVar;
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzffz
    public final /* bridge */ /* synthetic */ zzffz zzc(String str) {
        str.getClass();
        this.zzc = str;
        return this;
    }

    @Override // com.google.android.gms.internal.ads.zzffz
    public final /* bridge */ /* synthetic */ zzffz zzd(Context context) {
        context.getClass();
        this.zzb = context;
        return this;
    }
}
