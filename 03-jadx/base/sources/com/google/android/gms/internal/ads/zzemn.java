package com.google.android.gms.internal.ads;

import android.os.RemoteException;
import com.google.android.gms.dynamic.IObjectWrapper;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzemn extends zzcbe implements zzddg {
    private zzcbf zza;
    private zzddf zzb;
    private zzdko zzc;

    @Override // com.google.android.gms.internal.ads.zzddg
    public final synchronized void zza(zzddf zzddfVar) {
        this.zzb = zzddfVar;
    }

    public final synchronized void zzc(zzcbf zzcbfVar) {
        this.zza = zzcbfVar;
    }

    public final synchronized void zzd(zzdko zzdkoVar) {
        this.zzc = zzdkoVar;
    }

    @Override // com.google.android.gms.internal.ads.zzcbf
    public final synchronized void zze(IObjectWrapper iObjectWrapper) throws RemoteException {
        zzdko zzdkoVar = this.zzc;
        if (zzdkoVar != null) {
            final zzela zzelaVar = ((zzepn) zzdkoVar).zzc;
            final zzfjk zzfjkVar = ((zzepn) zzdkoVar).zzb;
            final zzfjv zzfjvVar = ((zzepn) zzdkoVar).zza;
            final zzepn zzepnVar = (zzepn) zzdkoVar;
            ((zzepn) zzdkoVar).zzd.zzc().execute(new Runnable(zzepnVar, zzfjvVar, zzfjkVar, zzelaVar) { // from class: com.google.android.gms.internal.ads.zzepm
                private final /* synthetic */ zzfjv zza;
                private final /* synthetic */ zzfjk zzb;
                private final /* synthetic */ zzela zzc;

                {
                    this.zza = zzfjvVar;
                    this.zzb = zzfjkVar;
                    this.zzc = zzelaVar;
                }

                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    zzepq.zze(this.zza, this.zzb, this.zzc);
                }
            });
        }
    }

    @Override // com.google.android.gms.internal.ads.zzcbf
    public final synchronized void zzf(IObjectWrapper iObjectWrapper, int i) throws RemoteException {
        zzdko zzdkoVar = this.zzc;
        if (zzdkoVar != null) {
            String str = ((zzepn) zzdkoVar).zzc.zza;
            String.valueOf(str);
            int i2 = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzi("Fail to initialize adapter ".concat(String.valueOf(str)));
        }
    }

    @Override // com.google.android.gms.internal.ads.zzcbf
    public final synchronized void zzg(IObjectWrapper iObjectWrapper) throws RemoteException {
        zzddf zzddfVar = this.zzb;
        if (zzddfVar != null) {
            zzddfVar.zza();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzcbf
    public final synchronized void zzh(IObjectWrapper iObjectWrapper) throws RemoteException {
        zzcbf zzcbfVar = this.zza;
        if (zzcbfVar != null) {
            ((zzepp) zzcbfVar).zza.zzh();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzcbf
    public final synchronized void zzi(IObjectWrapper iObjectWrapper) throws RemoteException {
        zzcbf zzcbfVar = this.zza;
        if (zzcbfVar != null) {
            ((zzepp) zzcbfVar).zzd.zza();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzcbf
    public final synchronized void zzj(IObjectWrapper iObjectWrapper) throws RemoteException {
        zzcbf zzcbfVar = this.zza;
        if (zzcbfVar != null) {
            zzcbfVar.zzj(iObjectWrapper);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzcbf
    public final synchronized void zzk(IObjectWrapper iObjectWrapper, zzcbg zzcbgVar) throws RemoteException {
        zzcbf zzcbfVar = this.zza;
        if (zzcbfVar != null) {
            ((zzepp) zzcbfVar).zzd.zzb(zzcbgVar);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzcbf
    public final synchronized void zzl(IObjectWrapper iObjectWrapper) throws RemoteException {
        zzcbf zzcbfVar = this.zza;
        if (zzcbfVar != null) {
            ((zzepp) zzcbfVar).zzb.onAdClicked();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzcbf
    public final synchronized void zzm(IObjectWrapper iObjectWrapper, int i) throws RemoteException {
        zzddf zzddfVar = this.zzb;
        if (zzddfVar != null) {
            zzddfVar.zzb(i);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzcbf
    public final synchronized void zzn(IObjectWrapper iObjectWrapper) throws RemoteException {
        zzcbf zzcbfVar = this.zza;
        if (zzcbfVar != null) {
            ((zzepp) zzcbfVar).zzc.zzb();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzcbf
    public final synchronized void zzo(IObjectWrapper iObjectWrapper) throws RemoteException {
        zzcbf zzcbfVar = this.zza;
        if (zzcbfVar != null) {
            ((zzepp) zzcbfVar).zzc.zzf();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzcbf
    public final synchronized void zzp(IObjectWrapper iObjectWrapper) throws RemoteException {
        zzcbf zzcbfVar = this.zza;
        if (zzcbfVar != null) {
            ((zzepp) zzcbfVar).zzd.zzb(null);
        }
    }
}
