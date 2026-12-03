package com.google.android.gms.internal.ads;

import android.content.Context;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhn implements zzhh {
    private final Context zza;
    private final zzhh zzb;

    public zzhn(Context context) {
        zzhp zzhpVar = new zzhp();
        this.zza = context.getApplicationContext();
        this.zzb = zzhpVar;
    }

    @Override // com.google.android.gms.internal.ads.zzhh
    public final /* bridge */ /* synthetic */ zzhi zza() {
        return new zzho(this.zza, this.zzb.zza());
    }
}
