package com.google.android.gms.internal.ads;

import android.os.RemoteException;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzean extends zzcbp {
    final /* synthetic */ zzeao zza;

    zzean(zzeao zzeaoVar) {
        Objects.requireNonNull(zzeaoVar);
        this.zza = zzeaoVar;
    }

    @Override // com.google.android.gms.internal.ads.zzcbq
    public final void zze() throws RemoteException {
        zzeao zzeaoVar = this.zza;
        zzeaoVar.zze().zzm(zzeaoVar.zzd());
    }

    @Override // com.google.android.gms.internal.ads.zzcbq
    public final void zzf() throws RemoteException {
        zzeao zzeaoVar = this.zza;
        zzeaoVar.zze().zzo(zzeaoVar.zzd());
    }

    @Override // com.google.android.gms.internal.ads.zzcbq
    public final void zzg(zzcbk zzcbkVar) throws RemoteException {
        zzeao zzeaoVar = this.zza;
        zzeaoVar.zze().zzp(zzeaoVar.zzd(), zzcbkVar);
    }

    @Override // com.google.android.gms.internal.ads.zzcbq
    public final void zzh(int i) throws RemoteException {
        zzeao zzeaoVar = this.zza;
        zzeaoVar.zze().zzn(zzeaoVar.zzd(), i);
    }

    @Override // com.google.android.gms.internal.ads.zzcbq
    public final void zzi(com.google.android.gms.ads.internal.client.zze zzeVar) throws RemoteException {
        zzeao zzeaoVar = this.zza;
        zzeaoVar.zze().zzn(zzeaoVar.zzd(), zzeVar.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzcbq
    public final void zzj() throws RemoteException {
        zzeao zzeaoVar = this.zza;
        zzeaoVar.zze().zzq(zzeaoVar.zzd());
    }

    @Override // com.google.android.gms.internal.ads.zzcbq
    public final void zzk() throws RemoteException {
        zzeao zzeaoVar = this.zza;
        zzeaoVar.zze().zzr(zzeaoVar.zzd());
    }
}
