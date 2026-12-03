package com.google.android.gms.internal.ads;

import android.os.IInterface;
import android.os.RemoteException;
import com.google.android.gms.dynamic.IObjectWrapper;
import java.util.List;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public interface zzcdr extends IInterface {
    void zze(IObjectWrapper iObjectWrapper, zzcdv zzcdvVar, zzcdo zzcdoVar) throws RemoteException;

    void zzf(IObjectWrapper iObjectWrapper) throws RemoteException;

    void zzg(List list, IObjectWrapper iObjectWrapper, zzbyv zzbyvVar) throws RemoteException;

    void zzh(List list, IObjectWrapper iObjectWrapper, zzbyv zzbyvVar) throws RemoteException;

    void zzi(zzbyy zzbyyVar) throws RemoteException;

    void zzj(IObjectWrapper iObjectWrapper) throws RemoteException;

    void zzk(List list, IObjectWrapper iObjectWrapper, zzbyv zzbyvVar) throws RemoteException;

    void zzl(List list, IObjectWrapper iObjectWrapper, zzbyv zzbyvVar) throws RemoteException;

    IObjectWrapper zzm(IObjectWrapper iObjectWrapper, IObjectWrapper iObjectWrapper2, String str, IObjectWrapper iObjectWrapper3) throws RemoteException;
}
