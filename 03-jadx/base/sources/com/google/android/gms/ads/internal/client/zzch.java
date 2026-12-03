package com.google.android.gms.ads.internal.client;

import android.os.Bundle;
import android.os.IInterface;
import android.os.RemoteException;
import com.google.android.gms.internal.ads.zzbfo;
import com.google.android.gms.internal.ads.zzbuh;
import com.google.android.gms.internal.ads.zzcbn;
import java.util.List;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public interface zzch extends IInterface {
    void zze(List list, zzcb zzcbVar) throws RemoteException;

    boolean zzf(String str) throws RemoteException;

    zzcbn zzg(String str) throws RemoteException;

    boolean zzh(String str) throws RemoteException;

    zzbfo zzi(String str) throws RemoteException;

    boolean zzj(String str) throws RemoteException;

    zzbu zzk(String str) throws RemoteException;

    void zzl(zzbuh zzbuhVar) throws RemoteException;

    boolean zzm(String str, zzfp zzfpVar, zzce zzceVar) throws RemoteException;

    boolean zzn(int i, String str) throws RemoteException;

    zzbu zzo(String str) throws RemoteException;

    zzbfo zzp(String str) throws RemoteException;

    zzcbn zzq(String str) throws RemoteException;

    zzfp zzr(int i, String str) throws RemoteException;

    Bundle zzs(int i) throws RemoteException;

    int zzt(int i, String str) throws RemoteException;

    boolean zzu(int i, String str) throws RemoteException;

    void zzv(int i) throws RemoteException;
}
