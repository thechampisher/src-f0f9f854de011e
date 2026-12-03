package com.google.android.gms.internal.ads;

import android.app.Activity;
import android.content.Context;
import android.os.Bundle;
import android.os.RemoteException;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;
import com.google.android.gms.common.internal.Preconditions;
import com.google.android.gms.dynamic.IObjectWrapper;
import com.google.android.gms.dynamic.ObjectWrapper;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfjb extends zzcbm {
    private final zzfix zza;
    private final zzfio zzb;
    private final String zzc;
    private final zzfjw zzd;
    private final Context zze;
    private final VersionInfoParcel zzf;
    private final zzazz zzg;
    private final zzdyq zzh;
    private zzdur zzi;
    private boolean zzj = ((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzbp)).booleanValue();

    public zzfjb(String str, zzfix zzfixVar, Context context, zzfio zzfioVar, zzfjw zzfjwVar, VersionInfoParcel versionInfoParcel, zzazz zzazzVar, zzdyq zzdyqVar) {
        this.zzc = str;
        this.zza = zzfixVar;
        this.zzb = zzfioVar;
        this.zzd = zzfjwVar;
        this.zze = context;
        this.zzf = versionInfoParcel;
        this.zzg = zzazzVar;
        this.zzh = zzdyqVar;
    }

    private final synchronized void zzy(com.google.android.gms.ads.internal.client.zzm zzmVar, zzcbu zzcbuVar, int i) throws RemoteException {
        if (!zzmVar.zzb()) {
            boolean z = false;
            if (((Boolean) zzbjt.zzk.zze()).booleanValue()) {
                if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzmB)).booleanValue()) {
                    z = true;
                }
            }
            if (this.zzf.clientJarVersion < ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzmC)).intValue() || !z) {
                Preconditions.checkMainThread("#008 Must be called on the main UI thread.");
            }
        }
        zzfio zzfioVar = this.zzb;
        zzfioVar.zzh(zzcbuVar);
        com.google.android.gms.ads.internal.zzt.zzc();
        if (com.google.android.gms.ads.internal.util.zzs.zzK(this.zze) && zzmVar.zzs == null) {
            int i2 = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzf("Failed to load the ad because app ID is missing.");
            zzfioVar.zzdJ(zzflf.zzd(4, null, null));
        } else {
            if (this.zzi != null) {
                return;
            }
            zzfiq zzfiqVar = new zzfiq(null);
            zzfix zzfixVar = this.zza;
            zzfixVar.zzj(i);
            zzfixVar.zza(zzmVar, this.zzc, zzfiqVar, new zzfja(this));
        }
    }

    @Override // com.google.android.gms.internal.ads.zzcbn
    public final synchronized void zzb(IObjectWrapper iObjectWrapper) throws RemoteException {
        zzk(iObjectWrapper, this.zzj);
    }

    @Override // com.google.android.gms.internal.ads.zzcbn
    public final synchronized void zzc(com.google.android.gms.ads.internal.client.zzm zzmVar, zzcbu zzcbuVar) throws RemoteException {
        zzy(zzmVar, zzcbuVar, 2);
    }

    @Override // com.google.android.gms.internal.ads.zzcbn
    public final synchronized void zzd(com.google.android.gms.ads.internal.client.zzm zzmVar, zzcbu zzcbuVar) throws RemoteException {
        zzy(zzmVar, zzcbuVar, 3);
    }

    @Override // com.google.android.gms.internal.ads.zzcbn
    public final void zze(zzcbq zzcbqVar) {
        Preconditions.checkMainThread("#008 Must be called on the main UI thread.");
        this.zzb.zzi(zzcbqVar);
    }

    @Override // com.google.android.gms.internal.ads.zzcbn
    public final void zzf(com.google.android.gms.ads.internal.client.zzdn zzdnVar) {
        if (zzdnVar == null) {
            this.zzb.zzk(null);
        } else {
            this.zzb.zzk(new zzfiz(this, zzdnVar));
        }
    }

    @Override // com.google.android.gms.internal.ads.zzcbn
    public final Bundle zzg() {
        Preconditions.checkMainThread("#008 Must be called on the main UI thread.");
        zzdur zzdurVar = this.zzi;
        return zzdurVar != null ? zzdurVar.zzg() : new Bundle();
    }

    @Override // com.google.android.gms.internal.ads.zzcbn
    public final synchronized void zzh(zzccb zzccbVar) {
        Preconditions.checkMainThread("#008 Must be called on the main UI thread.");
        zzfjw zzfjwVar = this.zzd;
        zzfjwVar.zza = zzccbVar.zza;
        zzfjwVar.zzb = zzccbVar.zzb;
    }

    @Override // com.google.android.gms.internal.ads.zzcbn
    public final boolean zzi() {
        Preconditions.checkMainThread("#008 Must be called on the main UI thread.");
        zzdur zzdurVar = this.zzi;
        return (zzdurVar == null || zzdurVar.zzb()) ? false : true;
    }

    @Override // com.google.android.gms.internal.ads.zzcbn
    public final synchronized String zzj() throws RemoteException {
        zzdur zzdurVar = this.zzi;
        if (zzdurVar == null || zzdurVar.zzn() == null) {
            return null;
        }
        return zzdurVar.zzn().zze();
    }

    @Override // com.google.android.gms.internal.ads.zzcbn
    public final synchronized void zzk(IObjectWrapper iObjectWrapper, boolean z) throws RemoteException {
        Preconditions.checkMainThread("#008 Must be called on the main UI thread.");
        if (this.zzi == null) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzi("Rewarded can not be shown before loaded");
            this.zzb.zzj(zzflf.zzd(9, null, null));
        } else {
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzdG)).booleanValue()) {
                this.zzg.zzb().zzi(new Throwable().getStackTrace());
            }
            this.zzi.zza(z, (Activity) ObjectWrapper.unwrap(iObjectWrapper));
        }
    }

    @Override // com.google.android.gms.internal.ads.zzcbn
    public final zzcbk zzl() {
        Preconditions.checkMainThread("#008 Must be called on the main UI thread.");
        zzdur zzdurVar = this.zzi;
        if (zzdurVar != null) {
            return zzdurVar.zzc();
        }
        return null;
    }

    @Override // com.google.android.gms.internal.ads.zzcbn
    public final com.google.android.gms.ads.internal.client.zzdx zzm() {
        zzdur zzdurVar;
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzhI)).booleanValue() && (zzdurVar = this.zzi) != null) {
            return zzdurVar.zzn();
        }
        return null;
    }

    @Override // com.google.android.gms.internal.ads.zzcbn
    public final String zzn() {
        return this.zzc;
    }

    @Override // com.google.android.gms.internal.ads.zzcbn
    public final void zzo(com.google.android.gms.ads.internal.client.zzdq zzdqVar) {
        Preconditions.checkMainThread("setOnPaidEventListener must be called on the main UI thread.");
        try {
            if (!zzdqVar.zzf()) {
                this.zzh.zzb();
            }
        } catch (RemoteException e) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zze("Error in making CSI ping for reporting paid event callback", e);
        }
        this.zzb.zzl(zzdqVar);
    }

    @Override // com.google.android.gms.internal.ads.zzcbn
    public final synchronized void zzp(boolean z) {
        Preconditions.checkMainThread("setImmersiveMode must be called on the main UI thread.");
        this.zzj = z;
    }

    @Override // com.google.android.gms.internal.ads.zzcbn
    public final synchronized long zzq() {
        zzdur zzdurVar = this.zzi;
        if (zzdurVar == null || zzdurVar.zzo() == null) {
            return 0L;
        }
        return zzdurVar.zzo().zza();
    }

    @Override // com.google.android.gms.internal.ads.zzcbn
    public final synchronized void zzr(long j) {
        zzdur zzdurVar = this.zzi;
        if (zzdurVar == null || zzdurVar.zzo() == null) {
            return;
        }
        zzdurVar.zzo().zzb(j);
    }

    @Override // com.google.android.gms.internal.ads.zzcbn
    public final void zzs(zzcbv zzcbvVar) {
        Preconditions.checkMainThread("#008 Must be called on the main UI thread.");
        this.zzb.zzp(zzcbvVar);
    }

    public final void zzu(zzfsb zzfsbVar) {
        this.zzb.zzo(zzfsbVar);
    }

    final /* synthetic */ zzfjw zzv() {
        return this.zzd;
    }

    final /* synthetic */ zzdur zzw() {
        return this.zzi;
    }

    final /* synthetic */ void zzx(zzdur zzdurVar) {
        this.zzi = zzdurVar;
    }
}
