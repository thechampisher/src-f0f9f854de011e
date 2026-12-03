package com.google.android.gms.internal.ads;

import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.gms.dynamic.IObjectWrapper;
import java.util.List;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcdp extends zzbdj implements zzcdr {
    zzcdp(IBinder iBinder) {
        super(iBinder, "com.google.android.gms.ads.internal.signals.ISignalGenerator");
    }

    @Override // com.google.android.gms.internal.ads.zzcdr
    public final void zze(IObjectWrapper iObjectWrapper, zzcdv zzcdvVar, zzcdo zzcdoVar) throws RemoteException {
        Parcel parcelZza = zza();
        zzbdl.zze(parcelZza, iObjectWrapper);
        zzbdl.zzc(parcelZza, zzcdvVar);
        zzbdl.zze(parcelZza, zzcdoVar);
        zzda(1, parcelZza);
    }

    @Override // com.google.android.gms.internal.ads.zzcdr
    public final void zzf(IObjectWrapper iObjectWrapper) throws RemoteException {
        throw null;
    }

    @Override // com.google.android.gms.internal.ads.zzcdr
    public final void zzg(List list, IObjectWrapper iObjectWrapper, zzbyv zzbyvVar) throws RemoteException {
        throw null;
    }

    @Override // com.google.android.gms.internal.ads.zzcdr
    public final void zzh(List list, IObjectWrapper iObjectWrapper, zzbyv zzbyvVar) throws RemoteException {
        throw null;
    }

    @Override // com.google.android.gms.internal.ads.zzcdr
    public final void zzi(zzbyy zzbyyVar) throws RemoteException {
        throw null;
    }

    @Override // com.google.android.gms.internal.ads.zzcdr
    public final void zzj(IObjectWrapper iObjectWrapper) throws RemoteException {
        Parcel parcelZza = zza();
        zzbdl.zze(parcelZza, iObjectWrapper);
        zzda(8, parcelZza);
    }

    @Override // com.google.android.gms.internal.ads.zzcdr
    public final void zzk(List list, IObjectWrapper iObjectWrapper, zzbyv zzbyvVar) throws RemoteException {
        throw null;
    }

    @Override // com.google.android.gms.internal.ads.zzcdr
    public final void zzl(List list, IObjectWrapper iObjectWrapper, zzbyv zzbyvVar) throws RemoteException {
        throw null;
    }

    @Override // com.google.android.gms.internal.ads.zzcdr
    public final IObjectWrapper zzm(IObjectWrapper iObjectWrapper, IObjectWrapper iObjectWrapper2, String str, IObjectWrapper iObjectWrapper3) throws RemoteException {
        Parcel parcelZza = zza();
        zzbdl.zze(parcelZza, iObjectWrapper);
        zzbdl.zze(parcelZza, iObjectWrapper2);
        parcelZza.writeString(str);
        zzbdl.zze(parcelZza, iObjectWrapper3);
        Parcel parcelZzcZ = zzcZ(11, parcelZza);
        IObjectWrapper iObjectWrapperAsInterface = IObjectWrapper.Stub.asInterface(parcelZzcZ.readStrongBinder());
        parcelZzcZ.recycle();
        return iObjectWrapperAsInterface;
    }
}
