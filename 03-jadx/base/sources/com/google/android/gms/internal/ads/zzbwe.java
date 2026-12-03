package com.google.android.gms.internal.ads;

import android.os.Bundle;
import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.gms.dynamic.IObjectWrapper;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzbwe extends zzbdj implements zzbwg {
    zzbwe(IBinder iBinder) {
        super(iBinder, "com.google.android.gms.ads.internal.mediation.client.rtb.IRtbAdapter");
    }

    @Override // com.google.android.gms.internal.ads.zzbwg
    public final void zze(IObjectWrapper iObjectWrapper, String str, Bundle bundle, Bundle bundle2, com.google.android.gms.ads.internal.client.zzr zzrVar, zzbwj zzbwjVar) throws RemoteException {
        Parcel parcelZza = zza();
        zzbdl.zze(parcelZza, iObjectWrapper);
        parcelZza.writeString(str);
        zzbdl.zzc(parcelZza, bundle);
        zzbdl.zzc(parcelZza, bundle2);
        zzbdl.zzc(parcelZza, zzrVar);
        zzbdl.zze(parcelZza, zzbwjVar);
        zzda(1, parcelZza);
    }

    @Override // com.google.android.gms.internal.ads.zzbwg
    public final zzbwv zzf() throws RemoteException {
        Parcel parcelZzcZ = zzcZ(2, zza());
        zzbwv zzbwvVar = (zzbwv) zzbdl.zzb(parcelZzcZ, zzbwv.CREATOR);
        parcelZzcZ.recycle();
        return zzbwvVar;
    }

    @Override // com.google.android.gms.internal.ads.zzbwg
    public final zzbwv zzg() throws RemoteException {
        Parcel parcelZzcZ = zzcZ(3, zza());
        zzbwv zzbwvVar = (zzbwv) zzbdl.zzb(parcelZzcZ, zzbwv.CREATOR);
        parcelZzcZ.recycle();
        return zzbwvVar;
    }

    @Override // com.google.android.gms.internal.ads.zzbwg
    public final com.google.android.gms.ads.internal.client.zzea zzh() throws RemoteException {
        Parcel parcelZzcZ = zzcZ(5, zza());
        com.google.android.gms.ads.internal.client.zzea zzeaVarZzb = com.google.android.gms.ads.internal.client.zzdz.zzb(parcelZzcZ.readStrongBinder());
        parcelZzcZ.recycle();
        return zzeaVarZzb;
    }

    @Override // com.google.android.gms.internal.ads.zzbwg
    public final void zzi(String str, String str2, com.google.android.gms.ads.internal.client.zzm zzmVar, IObjectWrapper iObjectWrapper, zzbvu zzbvuVar, zzbun zzbunVar, com.google.android.gms.ads.internal.client.zzr zzrVar) throws RemoteException {
        Parcel parcelZza = zza();
        parcelZza.writeString(str);
        parcelZza.writeString(str2);
        zzbdl.zzc(parcelZza, zzmVar);
        zzbdl.zze(parcelZza, iObjectWrapper);
        zzbdl.zze(parcelZza, zzbvuVar);
        zzbdl.zze(parcelZza, zzbunVar);
        zzbdl.zzc(parcelZza, zzrVar);
        zzda(13, parcelZza);
    }

    @Override // com.google.android.gms.internal.ads.zzbwg
    public final void zzj(String str, String str2, com.google.android.gms.ads.internal.client.zzm zzmVar, IObjectWrapper iObjectWrapper, zzbvx zzbvxVar, zzbun zzbunVar) throws RemoteException {
        Parcel parcelZza = zza();
        parcelZza.writeString(str);
        parcelZza.writeString(str2);
        zzbdl.zzc(parcelZza, zzmVar);
        zzbdl.zze(parcelZza, iObjectWrapper);
        zzbdl.zze(parcelZza, zzbvxVar);
        zzbdl.zze(parcelZza, zzbunVar);
        zzda(14, parcelZza);
    }

    @Override // com.google.android.gms.internal.ads.zzbwg
    public final boolean zzk(IObjectWrapper iObjectWrapper) throws RemoteException {
        Parcel parcelZza = zza();
        zzbdl.zze(parcelZza, iObjectWrapper);
        Parcel parcelZzcZ = zzcZ(15, parcelZza);
        boolean zZza = zzbdl.zza(parcelZzcZ);
        parcelZzcZ.recycle();
        return zZza;
    }

    @Override // com.google.android.gms.internal.ads.zzbwg
    public final void zzl(String str, String str2, com.google.android.gms.ads.internal.client.zzm zzmVar, IObjectWrapper iObjectWrapper, zzbwd zzbwdVar, zzbun zzbunVar) throws RemoteException {
        Parcel parcelZza = zza();
        parcelZza.writeString(str);
        parcelZza.writeString(str2);
        zzbdl.zzc(parcelZza, zzmVar);
        zzbdl.zze(parcelZza, iObjectWrapper);
        zzbdl.zze(parcelZza, zzbwdVar);
        zzbdl.zze(parcelZza, zzbunVar);
        zzda(16, parcelZza);
    }

    @Override // com.google.android.gms.internal.ads.zzbwg
    public final boolean zzm(IObjectWrapper iObjectWrapper) throws RemoteException {
        Parcel parcelZza = zza();
        zzbdl.zze(parcelZza, iObjectWrapper);
        Parcel parcelZzcZ = zzcZ(17, parcelZza);
        boolean zZza = zzbdl.zza(parcelZzcZ);
        parcelZzcZ.recycle();
        return zZza;
    }

    @Override // com.google.android.gms.internal.ads.zzbwg
    public final void zzn(String str, String str2, com.google.android.gms.ads.internal.client.zzm zzmVar, IObjectWrapper iObjectWrapper, zzbwa zzbwaVar, zzbun zzbunVar) throws RemoteException {
        Parcel parcelZza = zza();
        parcelZza.writeString(str);
        parcelZza.writeString(str2);
        zzbdl.zzc(parcelZza, zzmVar);
        zzbdl.zze(parcelZza, iObjectWrapper);
        zzbdl.zze(parcelZza, zzbwaVar);
        zzbdl.zze(parcelZza, zzbunVar);
        zzda(18, parcelZza);
    }

    @Override // com.google.android.gms.internal.ads.zzbwg
    public final void zzo(String str) throws RemoteException {
        Parcel parcelZza = zza();
        parcelZza.writeString(str);
        zzda(19, parcelZza);
    }

    @Override // com.google.android.gms.internal.ads.zzbwg
    public final void zzp(String str, String str2, com.google.android.gms.ads.internal.client.zzm zzmVar, IObjectWrapper iObjectWrapper, zzbwd zzbwdVar, zzbun zzbunVar) throws RemoteException {
        Parcel parcelZza = zza();
        parcelZza.writeString(str);
        parcelZza.writeString(str2);
        zzbdl.zzc(parcelZza, zzmVar);
        zzbdl.zze(parcelZza, iObjectWrapper);
        zzbdl.zze(parcelZza, zzbwdVar);
        zzbdl.zze(parcelZza, zzbunVar);
        zzda(20, parcelZza);
    }

    @Override // com.google.android.gms.internal.ads.zzbwg
    public final void zzq(String str, String str2, com.google.android.gms.ads.internal.client.zzm zzmVar, IObjectWrapper iObjectWrapper, zzbvu zzbvuVar, zzbun zzbunVar, com.google.android.gms.ads.internal.client.zzr zzrVar) throws RemoteException {
        Parcel parcelZza = zza();
        parcelZza.writeString(str);
        parcelZza.writeString(str2);
        zzbdl.zzc(parcelZza, zzmVar);
        zzbdl.zze(parcelZza, iObjectWrapper);
        zzbdl.zze(parcelZza, zzbvuVar);
        zzbdl.zze(parcelZza, zzbunVar);
        zzbdl.zzc(parcelZza, zzrVar);
        zzda(21, parcelZza);
    }

    @Override // com.google.android.gms.internal.ads.zzbwg
    public final void zzr(String str, String str2, com.google.android.gms.ads.internal.client.zzm zzmVar, IObjectWrapper iObjectWrapper, zzbwa zzbwaVar, zzbun zzbunVar, zzbky zzbkyVar) throws RemoteException {
        Parcel parcelZza = zza();
        parcelZza.writeString(str);
        parcelZza.writeString(str2);
        zzbdl.zzc(parcelZza, zzmVar);
        zzbdl.zze(parcelZza, iObjectWrapper);
        zzbdl.zze(parcelZza, zzbwaVar);
        zzbdl.zze(parcelZza, zzbunVar);
        zzbdl.zzc(parcelZza, zzbkyVar);
        zzda(22, parcelZza);
    }

    @Override // com.google.android.gms.internal.ads.zzbwg
    public final void zzs(String str, String str2, com.google.android.gms.ads.internal.client.zzm zzmVar, IObjectWrapper iObjectWrapper, zzbvr zzbvrVar, zzbun zzbunVar) throws RemoteException {
        Parcel parcelZza = zza();
        parcelZza.writeString(str);
        parcelZza.writeString(str2);
        zzbdl.zzc(parcelZza, zzmVar);
        zzbdl.zze(parcelZza, iObjectWrapper);
        zzbdl.zze(parcelZza, zzbvrVar);
        zzbdl.zze(parcelZza, zzbunVar);
        zzda(23, parcelZza);
    }

    @Override // com.google.android.gms.internal.ads.zzbwg
    public final boolean zzt(IObjectWrapper iObjectWrapper) throws RemoteException {
        Parcel parcelZza = zza();
        zzbdl.zze(parcelZza, iObjectWrapper);
        Parcel parcelZzcZ = zzcZ(24, parcelZza);
        boolean zZza = zzbdl.zza(parcelZzcZ);
        parcelZzcZ.recycle();
        return zZza;
    }
}
