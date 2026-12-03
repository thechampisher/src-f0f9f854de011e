package com.google.android.gms.internal.ads;

import android.app.Activity;
import android.os.RemoteException;
import com.google.android.gms.common.internal.Preconditions;
import com.google.android.gms.dynamic.IObjectWrapper;
import com.google.android.gms.dynamic.ObjectWrapper;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcul extends zzbfn {
    private final zzcuk zza;
    private final com.google.android.gms.ads.internal.client.zzbu zzb;
    private final zzffj zzc;
    private boolean zzd = ((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzbs)).booleanValue();
    private final zzdyq zze;

    public zzcul(zzcuk zzcukVar, com.google.android.gms.ads.internal.client.zzbu zzbuVar, zzffj zzffjVar, zzdyq zzdyqVar) {
        this.zza = zzcukVar;
        this.zzb = zzbuVar;
        this.zzc = zzffjVar;
        this.zze = zzdyqVar;
    }

    @Override // com.google.android.gms.internal.ads.zzbfo
    public final com.google.android.gms.ads.internal.client.zzbu zze() {
        return this.zzb;
    }

    @Override // com.google.android.gms.internal.ads.zzbfo
    public final void zzf(IObjectWrapper iObjectWrapper, zzbfv zzbfvVar) {
        try {
            this.zzc.zzp(zzbfvVar);
            this.zza.zzb((Activity) ObjectWrapper.unwrap(iObjectWrapper), zzbfvVar, this.zzd);
        } catch (RemoteException e) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzl("#007 Could not call remote method.", e);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbfo
    public final com.google.android.gms.ads.internal.client.zzdx zzg() {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzhI)).booleanValue()) {
            return this.zza.zzn();
        }
        return null;
    }

    @Override // com.google.android.gms.internal.ads.zzbfo
    public final void zzh(boolean z) {
        this.zzd = z;
    }

    @Override // com.google.android.gms.internal.ads.zzbfo
    public final void zzi(com.google.android.gms.ads.internal.client.zzdq zzdqVar) {
        Preconditions.checkMainThread("setOnPaidEventListener must be called on the main UI thread.");
        if (this.zzc != null) {
            try {
                if (!zzdqVar.zzf()) {
                    this.zze.zzb();
                }
            } catch (RemoteException e) {
                int i = com.google.android.gms.ads.internal.util.zze.zza;
                com.google.android.gms.ads.internal.util.client.zzo.zze("Error in making CSI ping for reporting paid event callback", e);
            }
            this.zzc.zzr(zzdqVar);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbfo
    public final String zzj() {
        try {
            return this.zzb.zzu();
        } catch (RemoteException e) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzl("#007 Could not call remote method.", e);
            return null;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbfo
    public final long zzk() {
        zzcuk zzcukVar = this.zza;
        if (zzcukVar == null || zzcukVar.zzo() == null) {
            return 0L;
        }
        return zzcukVar.zzo().zza();
    }

    @Override // com.google.android.gms.internal.ads.zzbfo
    public final void zzl(long j) {
        zzcuk zzcukVar = this.zza;
        if (zzcukVar == null || zzcukVar.zzo() == null) {
            return;
        }
        zzcukVar.zzo().zzb(j);
    }
}
