package com.google.android.gms.internal.ads;

import android.view.MotionEvent;
import com.google.android.gms.ads.nativead.NativeCustomFormatAd;
import java.util.Objects;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzdtk implements zzbkw {
    final /* synthetic */ String zza = NativeCustomFormatAd.ASSET_NAME_VIDEO;
    final /* synthetic */ zzdtl zzb;

    zzdtk(zzdtl zzdtlVar, String str) {
        Objects.requireNonNull(zzdtlVar);
        this.zzb = zzdtlVar;
    }

    @Override // com.google.android.gms.internal.ads.zzbkw
    public final void zza() {
        zzdtl zzdtlVar = this.zzb;
        if (zzdtlVar.zzc() != null) {
            zzdtlVar.zzc().zza(this.zza);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbkw
    public final void zzb(MotionEvent motionEvent) {
    }

    @Override // com.google.android.gms.internal.ads.zzbkw
    public final JSONObject zzc() {
        return null;
    }

    @Override // com.google.android.gms.internal.ads.zzbkw
    public final JSONObject zzd() {
        return null;
    }
}
