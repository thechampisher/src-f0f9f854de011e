package com.google.android.gms.internal.ads;

import android.content.Context;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;
import javax.annotation.Nullable;
import javax.annotation.ParametersAreNonnullByDefault;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
@ParametersAreNonnullByDefault
public final class zzbtn {
    static final com.google.android.gms.ads.internal.util.zzbc zza = new zzbtl();
    static final com.google.android.gms.ads.internal.util.zzbc zzb = new zzbtm();
    private final zzbsz zzc;

    public zzbtn(Context context, VersionInfoParcel versionInfoParcel, String str, @Nullable zzfpm zzfpmVar) {
        this.zzc = new zzbsz(context, versionInfoParcel, str, zza, zzb, zzfpmVar);
    }

    public final zzbtd zza(String str, zzbtg zzbtgVar, zzbtf zzbtfVar) {
        return new zzbtr(this.zzc, str, zzbtgVar, zzbtfVar);
    }

    public final zzbtw zzb() {
        return new zzbtw(this.zzc);
    }

    public final void zzc() {
        this.zzc.zzc();
    }
}
