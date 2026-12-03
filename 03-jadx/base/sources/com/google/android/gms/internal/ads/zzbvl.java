package com.google.android.gms.internal.ads;

import android.os.RemoteException;
import com.google.android.gms.ads.mediation.Adapter;
import com.google.android.gms.dynamic.ObjectWrapper;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzbvl extends zzbum {
    private final Adapter zza;
    private final zzcbf zzb;

    zzbvl(Adapter adapter, zzcbf zzcbfVar) {
        this.zza = adapter;
        this.zzb = zzcbfVar;
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final void zze() throws RemoteException {
        zzcbf zzcbfVar = this.zzb;
        if (zzcbfVar != null) {
            zzcbfVar.zzl(ObjectWrapper.wrap(this.zza));
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final void zzf() throws RemoteException {
        zzcbf zzcbfVar = this.zzb;
        if (zzcbfVar != null) {
            zzcbfVar.zzj(ObjectWrapper.wrap(this.zza));
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final void zzg(int i) throws RemoteException {
        zzcbf zzcbfVar = this.zzb;
        if (zzcbfVar != null) {
            zzcbfVar.zzm(ObjectWrapper.wrap(this.zza), i);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final void zzh() throws RemoteException {
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final void zzi() throws RemoteException {
        zzcbf zzcbfVar = this.zzb;
        if (zzcbfVar != null) {
            zzcbfVar.zzh(ObjectWrapper.wrap(this.zza));
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final void zzj() throws RemoteException {
        zzcbf zzcbfVar = this.zzb;
        if (zzcbfVar != null) {
            zzcbfVar.zzg(ObjectWrapper.wrap(this.zza));
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final void zzk() throws RemoteException {
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final void zzl(String str, String str2) throws RemoteException {
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final void zzm(zzbma zzbmaVar, String str) throws RemoteException {
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final void zzn() throws RemoteException {
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final void zzo() throws RemoteException {
        zzcbf zzcbfVar = this.zzb;
        if (zzcbfVar != null) {
            zzcbfVar.zzi(ObjectWrapper.wrap(this.zza));
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final void zzp(zzcbg zzcbgVar) throws RemoteException {
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final void zzq() throws RemoteException {
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final void zzr(zzcbk zzcbkVar) throws RemoteException {
        zzcbf zzcbfVar = this.zzb;
        if (zzcbfVar != null) {
            zzcbfVar.zzk(ObjectWrapper.wrap(this.zza), new zzcbg(zzcbkVar.zze(), zzcbkVar.zzf()));
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final void zzs(int i) throws RemoteException {
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final void zzt() throws RemoteException {
        zzcbf zzcbfVar = this.zzb;
        if (zzcbfVar != null) {
            zzcbfVar.zzo(ObjectWrapper.wrap(this.zza));
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final void zzu() throws RemoteException {
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final void zzv(String str) {
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final void zzw(int i, String str) throws RemoteException {
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final void zzx(com.google.android.gms.ads.internal.client.zze zzeVar) throws RemoteException {
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final void zzy(com.google.android.gms.ads.internal.client.zze zzeVar) {
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final void zzz() throws RemoteException {
        zzcbf zzcbfVar = this.zzb;
        if (zzcbfVar != null) {
            zzcbfVar.zzp(ObjectWrapper.wrap(this.zza));
        }
    }
}
