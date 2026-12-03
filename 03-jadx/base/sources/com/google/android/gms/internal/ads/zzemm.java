package com.google.android.gms.internal.ads;

import android.os.RemoteException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzemm extends zzbum implements zzddg {
    private zzbun zza;
    private zzddf zzb;

    @Override // com.google.android.gms.internal.ads.zzddg
    public final synchronized void zza(zzddf zzddfVar) {
        this.zzb = zzddfVar;
    }

    public final synchronized void zzc(zzbun zzbunVar) {
        this.zza = zzbunVar;
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final synchronized void zze() throws RemoteException {
        zzbun zzbunVar = this.zza;
        if (zzbunVar != null) {
            zzbunVar.zze();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final synchronized void zzf() throws RemoteException {
        zzbun zzbunVar = this.zza;
        if (zzbunVar != null) {
            zzbunVar.zzf();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final synchronized void zzg(int i) throws RemoteException {
        zzddf zzddfVar = this.zzb;
        if (zzddfVar != null) {
            zzddfVar.zzb(i);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final synchronized void zzh() throws RemoteException {
        zzbun zzbunVar = this.zza;
        if (zzbunVar != null) {
            zzbunVar.zzh();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final synchronized void zzi() throws RemoteException {
        zzbun zzbunVar = this.zza;
        if (zzbunVar != null) {
            zzbunVar.zzi();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final synchronized void zzj() throws RemoteException {
        zzbun zzbunVar = this.zza;
        if (zzbunVar != null) {
            zzbunVar.zzj();
        }
        zzddf zzddfVar = this.zzb;
        if (zzddfVar != null) {
            zzddfVar.zza();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final synchronized void zzk() throws RemoteException {
        zzbun zzbunVar = this.zza;
        if (zzbunVar != null) {
            zzbunVar.zzk();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final synchronized void zzl(String str, String str2) throws RemoteException {
        zzbun zzbunVar = this.zza;
        if (zzbunVar != null) {
            zzbunVar.zzl(str, str2);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final synchronized void zzm(zzbma zzbmaVar, String str) throws RemoteException {
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final synchronized void zzn() throws RemoteException {
        zzbun zzbunVar = this.zza;
        if (zzbunVar != null) {
            zzbunVar.zzn();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final synchronized void zzo() throws RemoteException {
        zzbun zzbunVar = this.zza;
        if (zzbunVar != null) {
            zzbunVar.zzo();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final synchronized void zzp(zzcbg zzcbgVar) throws RemoteException {
        zzbun zzbunVar = this.zza;
        if (zzbunVar != null) {
            zzbunVar.zzp(zzcbgVar);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final synchronized void zzq() throws RemoteException {
        zzbun zzbunVar = this.zza;
        if (zzbunVar != null) {
            zzbunVar.zzq();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final synchronized void zzr(zzcbk zzcbkVar) throws RemoteException {
        zzbun zzbunVar = this.zza;
        if (zzbunVar != null) {
            zzbunVar.zzr(zzcbkVar);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final synchronized void zzs(int i) throws RemoteException {
        zzbun zzbunVar = this.zza;
        if (zzbunVar != null) {
            zzbunVar.zzs(i);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final synchronized void zzt() throws RemoteException {
        zzbun zzbunVar = this.zza;
        if (zzbunVar != null) {
            zzbunVar.zzt();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final synchronized void zzu() throws RemoteException {
        zzbun zzbunVar = this.zza;
        if (zzbunVar != null) {
            zzbunVar.zzu();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final synchronized void zzv(String str) throws RemoteException {
        zzbun zzbunVar = this.zza;
        if (zzbunVar != null) {
            zzbunVar.zzv(str);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final synchronized void zzw(int i, String str) throws RemoteException {
        zzddf zzddfVar = this.zzb;
        if (zzddfVar != null) {
            zzddfVar.zzc(i, str);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final synchronized void zzx(com.google.android.gms.ads.internal.client.zze zzeVar) throws RemoteException {
        zzddf zzddfVar = this.zzb;
        if (zzddfVar != null) {
            zzddfVar.zzd(zzeVar);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final synchronized void zzy(com.google.android.gms.ads.internal.client.zze zzeVar) throws RemoteException {
        zzbun zzbunVar = this.zza;
        if (zzbunVar != null) {
            zzbunVar.zzy(zzeVar);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final synchronized void zzz() throws RemoteException {
        zzbun zzbunVar = this.zza;
        if (zzbunVar != null) {
            zzbunVar.zzz();
        }
    }
}
