package com.google.android.gms.internal.ads;

import android.content.Context;
import android.view.ViewGroup;
import com.google.android.gms.common.internal.Preconditions;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcgh {
    private final Context zza;
    private final zzcgs zzb;
    private final ViewGroup zzc;
    private final zzdyq zzd;
    private zzcgg zze;

    public zzcgh(Context context, ViewGroup viewGroup, zzcjz zzcjzVar, zzdyq zzdyqVar) {
        this.zza = context.getApplicationContext() != null ? context.getApplicationContext() : context;
        this.zzc = viewGroup;
        this.zzb = zzcjzVar;
        this.zze = null;
        this.zzd = zzdyqVar;
    }

    public final Integer zza() {
        zzcgg zzcggVar = this.zze;
        if (zzcggVar != null) {
            return zzcggVar.zzl();
        }
        return null;
    }

    public final void zzb(int i, int i2, int i3, int i4) {
        Preconditions.checkMainThread("The underlay may only be modified from the UI thread.");
        zzcgg zzcggVar = this.zze;
        if (zzcggVar != null) {
            zzcggVar.zzn(i, i2, i3, i4);
        }
    }

    public final void zzc(int i, int i2, int i3, int i4, int i5, boolean z, zzcgr zzcgrVar) {
        if (this.zze != null) {
            return;
        }
        zzcgs zzcgsVar = this.zzb;
        zzbic.zza(zzcgsVar.zzq().zzc(), zzcgsVar.zzi(), "vpr2");
        zzcgg zzcggVar = new zzcgg(this.zza, zzcgsVar, i5, z, zzcgsVar.zzq().zzc(), zzcgrVar, this.zzd);
        this.zze = zzcggVar;
        this.zzc.addView(zzcggVar, 0, new ViewGroup.LayoutParams(-1, -1));
        this.zze.zzn(i, i2, i3, i4);
        zzcgsVar.zzdn(false);
    }

    public final zzcgg zzd() {
        return this.zze;
    }

    public final void zze() {
        Preconditions.checkMainThread("onPause must be called from the UI thread.");
        zzcgg zzcggVar = this.zze;
        if (zzcggVar != null) {
            zzcggVar.zzr();
        }
    }

    public final void zzf() {
        Preconditions.checkMainThread("onDestroy must be called from the UI thread.");
        zzcgg zzcggVar = this.zze;
        if (zzcggVar != null) {
            zzcggVar.zzE();
            this.zzc.removeView(this.zze);
            this.zze = null;
        }
    }

    public final void zzg(int i) {
        zzcgg zzcggVar = this.zze;
        if (zzcggVar != null) {
            zzcggVar.zzm(i);
        }
    }
}
