package com.google.android.gms.internal.ads;

import android.text.TextUtils;
import java.util.Map;
import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzctg {
    private final String zza;
    private final zzbtw zzb;
    private final Executor zzc;
    private zzctl zzd;
    private final zzbov zze = new zzctd(this);
    private final zzbov zzf = new zzctf(this);

    public zzctg(String str, zzbtw zzbtwVar, Executor executor) {
        this.zza = str;
        this.zzb = zzbtwVar;
        this.zzc = executor;
    }

    public final void zza(zzctl zzctlVar) {
        zzbtw zzbtwVar = this.zzb;
        zzbtwVar.zzb("/updateActiveView", this.zze);
        zzbtwVar.zzb("/untrackActiveViewUnit", this.zzf);
        this.zzd = zzctlVar;
    }

    public final void zzb(zzcjz zzcjzVar) {
        zzcjzVar.zzab("/updateActiveView", this.zze);
        zzcjzVar.zzab("/untrackActiveViewUnit", this.zzf);
    }

    public final void zzc(zzcjz zzcjzVar) {
        zzcjzVar.zzac("/updateActiveView", this.zze);
        zzcjzVar.zzac("/untrackActiveViewUnit", this.zzf);
    }

    public final void zzd() {
        zzbtw zzbtwVar = this.zzb;
        zzbtwVar.zzc("/updateActiveView", this.zze);
        zzbtwVar.zzc("/untrackActiveViewUnit", this.zzf);
    }

    final /* synthetic */ boolean zze(Map map) {
        if (map == null) {
            return false;
        }
        String str = (String) map.get("hashCode");
        return !TextUtils.isEmpty(str) && str.equals(this.zza);
    }

    final /* synthetic */ Executor zzf() {
        return this.zzc;
    }

    final /* synthetic */ zzctl zzg() {
        return this.zzd;
    }
}
