package com.google.android.gms.internal.ads;

import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.gms.dynamic.IObjectWrapper;
import com.google.android.gms.dynamite.descriptors.com.google.android.gms.ads.dynamite.ModuleDescriptor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzbya extends zzbdj implements zzbyc {
    zzbya(IBinder iBinder) {
        super(iBinder, "com.google.android.gms.ads.internal.offline.IOfflineUtilsCreator");
    }

    @Override // com.google.android.gms.internal.ads.zzbyc
    public final zzbxz zze(IObjectWrapper iObjectWrapper, zzbuh zzbuhVar, int i) throws RemoteException {
        zzbxz zzbxxVar;
        Parcel parcelZza = zza();
        zzbdl.zze(parcelZza, iObjectWrapper);
        zzbdl.zze(parcelZza, zzbuhVar);
        parcelZza.writeInt(ModuleDescriptor.MODULE_VERSION);
        Parcel parcelZzcZ = zzcZ(1, parcelZza);
        IBinder strongBinder = parcelZzcZ.readStrongBinder();
        if (strongBinder == null) {
            zzbxxVar = null;
        } else {
            IInterface iInterfaceQueryLocalInterface = strongBinder.queryLocalInterface("com.google.android.gms.ads.internal.offline.IOfflineUtils");
            zzbxxVar = iInterfaceQueryLocalInterface instanceof zzbxz ? (zzbxz) iInterfaceQueryLocalInterface : new zzbxx(strongBinder);
        }
        parcelZzcZ.recycle();
        return zzbxxVar;
    }
}
