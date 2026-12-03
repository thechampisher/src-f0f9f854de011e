package com.google.android.gms.internal.ads;

import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.gms.dynamic.IObjectWrapper;
import com.google.android.gms.dynamite.descriptors.com.google.android.gms.ads.dynamite.ModuleDescriptor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzbpz extends zzbdj implements zzbqb {
    zzbpz(IBinder iBinder) {
        super(iBinder, "com.google.android.gms.ads.internal.h5.client.IH5AdsManagerCreator");
    }

    @Override // com.google.android.gms.internal.ads.zzbqb
    public final zzbpy zze(IObjectWrapper iObjectWrapper, zzbuh zzbuhVar, int i, zzbpv zzbpvVar) throws RemoteException {
        zzbpy zzbpwVar;
        Parcel parcelZza = zza();
        zzbdl.zze(parcelZza, iObjectWrapper);
        zzbdl.zze(parcelZza, zzbuhVar);
        parcelZza.writeInt(ModuleDescriptor.MODULE_VERSION);
        zzbdl.zze(parcelZza, zzbpvVar);
        Parcel parcelZzcZ = zzcZ(1, parcelZza);
        IBinder strongBinder = parcelZzcZ.readStrongBinder();
        if (strongBinder == null) {
            zzbpwVar = null;
        } else {
            IInterface iInterfaceQueryLocalInterface = strongBinder.queryLocalInterface("com.google.android.gms.ads.internal.h5.client.IH5AdsManager");
            zzbpwVar = iInterfaceQueryLocalInterface instanceof zzbpy ? (zzbpy) iInterfaceQueryLocalInterface : new zzbpw(strongBinder);
        }
        parcelZzcZ.recycle();
        return zzbpwVar;
    }
}
