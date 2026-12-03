package com.google.android.gms.internal.ads;

import android.view.MotionEvent;
import android.view.ViewGroup;
import java.util.Map;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzdpu implements zzbkw {
    final /* synthetic */ zzdqv zza;
    final /* synthetic */ ViewGroup zzb;

    zzdpu(zzdqv zzdqvVar, ViewGroup viewGroup) {
        this.zza = zzdqvVar;
        this.zzb = viewGroup;
    }

    @Override // com.google.android.gms.internal.ads.zzbkw
    public final void zza() {
        zzgvm zzgvmVar = zzdpt.zza;
        zzdqv zzdqvVar = this.zza;
        Map mapZzj = zzdqvVar.zzj();
        if (mapZzj == null) {
            return;
        }
        int size = zzgvmVar.size();
        int i = 0;
        while (i < size) {
            Object obj = mapZzj.get((String) zzgvmVar.get(i));
            i++;
            if (obj != null) {
                zzdqvVar.onClick(this.zzb);
                return;
            }
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbkw
    public final void zzb(MotionEvent motionEvent) {
        this.zza.onTouch(null, motionEvent);
    }

    @Override // com.google.android.gms.internal.ads.zzbkw
    public final JSONObject zzc() {
        return this.zza.zzo();
    }

    @Override // com.google.android.gms.internal.ads.zzbkw
    public final JSONObject zzd() {
        return this.zza.zzp();
    }
}
