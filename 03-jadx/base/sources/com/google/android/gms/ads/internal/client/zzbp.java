package com.google.android.gms.ads.internal.client;

import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.gms.ads.formats.AdManagerAdViewOptions;
import com.google.android.gms.ads.formats.PublisherAdViewOptions;
import com.google.android.gms.internal.ads.zzbdk;
import com.google.android.gms.internal.ads.zzbdl;
import com.google.android.gms.internal.ads.zzbky;
import com.google.android.gms.internal.ads.zzbmd;
import com.google.android.gms.internal.ads.zzbme;
import com.google.android.gms.internal.ads.zzbmg;
import com.google.android.gms.internal.ads.zzbmh;
import com.google.android.gms.internal.ads.zzbmj;
import com.google.android.gms.internal.ads.zzbmk;
import com.google.android.gms.internal.ads.zzbmm;
import com.google.android.gms.internal.ads.zzbmn;
import com.google.android.gms.internal.ads.zzbmq;
import com.google.android.gms.internal.ads.zzbmr;
import com.google.android.gms.internal.ads.zzbmt;
import com.google.android.gms.internal.ads.zzbmu;
import com.google.android.gms.internal.ads.zzbrg;
import com.google.android.gms.internal.ads.zzbro;
import com.google.android.gms.internal.ads.zzbrp;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public abstract class zzbp extends zzbdk implements zzbq {
    public zzbp() {
        super("com.google.android.gms.ads.internal.client.IAdLoaderBuilder");
    }

    @Override // com.google.android.gms.internal.ads.zzbdk
    protected final boolean zzdd(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
        zzbh zzbfVar = null;
        zzcp zzcpVar = null;
        switch (i) {
            case 1:
                zzbn zzbnVarZze = zze();
                parcel2.writeNoException();
                zzbdl.zze(parcel2, zzbnVarZze);
                return true;
            case 2:
                IBinder strongBinder = parcel.readStrongBinder();
                if (strongBinder != null) {
                    IInterface iInterfaceQueryLocalInterface = strongBinder.queryLocalInterface("com.google.android.gms.ads.internal.client.IAdListener");
                    zzbfVar = iInterfaceQueryLocalInterface instanceof zzbh ? (zzbh) iInterfaceQueryLocalInterface : new zzbf(strongBinder);
                }
                zzbdl.zzh(parcel);
                zzf(zzbfVar);
                parcel2.writeNoException();
                return true;
            case 3:
                zzbme zzbmeVarZzb = zzbmd.zzb(parcel.readStrongBinder());
                zzbdl.zzh(parcel);
                zzg(zzbmeVarZzb);
                parcel2.writeNoException();
                return true;
            case 4:
                zzbmh zzbmhVarZzb = zzbmg.zzb(parcel.readStrongBinder());
                zzbdl.zzh(parcel);
                zzh(zzbmhVarZzb);
                parcel2.writeNoException();
                return true;
            case 5:
                String string = parcel.readString();
                zzbmn zzbmnVarZzb = zzbmm.zzb(parcel.readStrongBinder());
                zzbmk zzbmkVarZzb = zzbmj.zzb(parcel.readStrongBinder());
                zzbdl.zzh(parcel);
                zzi(string, zzbmnVarZzb, zzbmkVarZzb);
                parcel2.writeNoException();
                return true;
            case 6:
                zzbky zzbkyVar = (zzbky) zzbdl.zzb(parcel, zzbky.CREATOR);
                zzbdl.zzh(parcel);
                zzj(zzbkyVar);
                parcel2.writeNoException();
                return true;
            case 7:
                IBinder strongBinder2 = parcel.readStrongBinder();
                if (strongBinder2 != null) {
                    IInterface iInterfaceQueryLocalInterface2 = strongBinder2.queryLocalInterface("com.google.android.gms.ads.internal.client.ICorrelationIdProvider");
                    zzcpVar = iInterfaceQueryLocalInterface2 instanceof zzcp ? (zzcp) iInterfaceQueryLocalInterface2 : new zzcp(strongBinder2);
                }
                zzbdl.zzh(parcel);
                zzq(zzcpVar);
                parcel2.writeNoException();
                return true;
            case 8:
                zzbmr zzbmrVarZzb = zzbmq.zzb(parcel.readStrongBinder());
                zzr zzrVar = (zzr) zzbdl.zzb(parcel, zzr.CREATOR);
                zzbdl.zzh(parcel);
                zzk(zzbmrVarZzb, zzrVar);
                parcel2.writeNoException();
                return true;
            case 9:
                PublisherAdViewOptions publisherAdViewOptions = (PublisherAdViewOptions) zzbdl.zzb(parcel, PublisherAdViewOptions.CREATOR);
                zzbdl.zzh(parcel);
                zzl(publisherAdViewOptions);
                parcel2.writeNoException();
                return true;
            case 10:
                zzbmu zzbmuVarZzb = zzbmt.zzb(parcel.readStrongBinder());
                zzbdl.zzh(parcel);
                zzm(zzbmuVarZzb);
                parcel2.writeNoException();
                return true;
            case 11:
            case 12:
            default:
                return false;
            case 13:
                zzbrg zzbrgVar = (zzbrg) zzbdl.zzb(parcel, zzbrg.CREATOR);
                zzbdl.zzh(parcel);
                zzn(zzbrgVar);
                parcel2.writeNoException();
                return true;
            case 14:
                zzbrp zzbrpVarZzb = zzbro.zzb(parcel.readStrongBinder());
                zzbdl.zzh(parcel);
                zzo(zzbrpVarZzb);
                parcel2.writeNoException();
                return true;
            case 15:
                AdManagerAdViewOptions adManagerAdViewOptions = (AdManagerAdViewOptions) zzbdl.zzb(parcel, AdManagerAdViewOptions.CREATOR);
                zzbdl.zzh(parcel);
                zzp(adManagerAdViewOptions);
                parcel2.writeNoException();
                return true;
        }
    }
}
