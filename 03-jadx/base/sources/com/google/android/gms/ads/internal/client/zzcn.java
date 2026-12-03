package com.google.android.gms.ads.internal.client;

import android.os.Parcel;
import android.os.RemoteException;
import com.google.android.gms.dynamic.IObjectWrapper;
import com.google.android.gms.internal.ads.zzbdk;
import com.google.android.gms.internal.ads.zzbdl;
import com.google.android.gms.internal.ads.zzbln;
import com.google.android.gms.internal.ads.zzbls;
import com.google.android.gms.internal.ads.zzbpu;
import com.google.android.gms.internal.ads.zzbpv;
import com.google.android.gms.internal.ads.zzbpy;
import com.google.android.gms.internal.ads.zzbug;
import com.google.android.gms.internal.ads.zzbuh;
import com.google.android.gms.internal.ads.zzbxz;
import com.google.android.gms.internal.ads.zzbyg;
import com.google.android.gms.internal.ads.zzcax;
import com.google.android.gms.internal.ads.zzcbn;
import com.google.android.gms.internal.ads.zzcdr;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public abstract class zzcn extends zzbdk implements zzco {
    public zzcn() {
        super("com.google.android.gms.ads.internal.client.IClientApi");
    }

    @Override // com.google.android.gms.internal.ads.zzbdk
    protected final boolean zzdd(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
        switch (i) {
            case 1:
                IObjectWrapper iObjectWrapperAsInterface = IObjectWrapper.Stub.asInterface(parcel.readStrongBinder());
                zzr zzrVar = (zzr) zzbdl.zzb(parcel, zzr.CREATOR);
                String string = parcel.readString();
                zzbuh zzbuhVarZzf = zzbug.zzf(parcel.readStrongBinder());
                int i3 = parcel.readInt();
                zzbdl.zzh(parcel);
                zzbu zzbuVarZzb = zzb(iObjectWrapperAsInterface, zzrVar, string, zzbuhVarZzf, i3);
                parcel2.writeNoException();
                zzbdl.zze(parcel2, zzbuVarZzb);
                return true;
            case 2:
                IObjectWrapper iObjectWrapperAsInterface2 = IObjectWrapper.Stub.asInterface(parcel.readStrongBinder());
                zzr zzrVar2 = (zzr) zzbdl.zzb(parcel, zzr.CREATOR);
                String string2 = parcel.readString();
                zzbuh zzbuhVarZzf2 = zzbug.zzf(parcel.readStrongBinder());
                int i4 = parcel.readInt();
                zzbdl.zzh(parcel);
                zzbu zzbuVarZzc = zzc(iObjectWrapperAsInterface2, zzrVar2, string2, zzbuhVarZzf2, i4);
                parcel2.writeNoException();
                zzbdl.zze(parcel2, zzbuVarZzc);
                return true;
            case 3:
                IObjectWrapper iObjectWrapperAsInterface3 = IObjectWrapper.Stub.asInterface(parcel.readStrongBinder());
                String string3 = parcel.readString();
                zzbuh zzbuhVarZzf3 = zzbug.zzf(parcel.readStrongBinder());
                int i5 = parcel.readInt();
                zzbdl.zzh(parcel);
                zzbq zzbqVarZzd = zzd(iObjectWrapperAsInterface3, string3, zzbuhVarZzf3, i5);
                parcel2.writeNoException();
                zzbdl.zze(parcel2, zzbqVarZzd);
                return true;
            case 4:
                IObjectWrapper.Stub.asInterface(parcel.readStrongBinder());
                zzbdl.zzh(parcel);
                parcel2.writeNoException();
                zzbdl.zze(parcel2, null);
                return true;
            case 5:
                IObjectWrapper iObjectWrapperAsInterface4 = IObjectWrapper.Stub.asInterface(parcel.readStrongBinder());
                IObjectWrapper iObjectWrapperAsInterface5 = IObjectWrapper.Stub.asInterface(parcel.readStrongBinder());
                zzbdl.zzh(parcel);
                zzbln zzblnVarZze = zze(iObjectWrapperAsInterface4, iObjectWrapperAsInterface5);
                parcel2.writeNoException();
                zzbdl.zze(parcel2, zzblnVarZze);
                return true;
            case 6:
                IObjectWrapper iObjectWrapperAsInterface6 = IObjectWrapper.Stub.asInterface(parcel.readStrongBinder());
                zzbuh zzbuhVarZzf4 = zzbug.zzf(parcel.readStrongBinder());
                int i6 = parcel.readInt();
                zzbdl.zzh(parcel);
                zzcax zzcaxVarZzf = zzf(iObjectWrapperAsInterface6, zzbuhVarZzf4, i6);
                parcel2.writeNoException();
                zzbdl.zze(parcel2, zzcaxVarZzf);
                return true;
            case 7:
                IObjectWrapper.Stub.asInterface(parcel.readStrongBinder());
                zzbdl.zzh(parcel);
                parcel2.writeNoException();
                zzbdl.zze(parcel2, null);
                return true;
            case 8:
                IObjectWrapper iObjectWrapperAsInterface7 = IObjectWrapper.Stub.asInterface(parcel.readStrongBinder());
                zzbdl.zzh(parcel);
                zzbyg zzbygVarZzg = zzg(iObjectWrapperAsInterface7);
                parcel2.writeNoException();
                zzbdl.zze(parcel2, zzbygVarZzg);
                return true;
            case 9:
                IObjectWrapper iObjectWrapperAsInterface8 = IObjectWrapper.Stub.asInterface(parcel.readStrongBinder());
                int i7 = parcel.readInt();
                zzbdl.zzh(parcel);
                zzcy zzcyVarZzi = zzi(iObjectWrapperAsInterface8, i7);
                parcel2.writeNoException();
                zzbdl.zze(parcel2, zzcyVarZzi);
                return true;
            case 10:
                IObjectWrapper iObjectWrapperAsInterface9 = IObjectWrapper.Stub.asInterface(parcel.readStrongBinder());
                zzr zzrVar3 = (zzr) zzbdl.zzb(parcel, zzr.CREATOR);
                String string4 = parcel.readString();
                int i8 = parcel.readInt();
                zzbdl.zzh(parcel);
                zzbu zzbuVarZzj = zzj(iObjectWrapperAsInterface9, zzrVar3, string4, i8);
                parcel2.writeNoException();
                zzbdl.zze(parcel2, zzbuVarZzj);
                return true;
            case 11:
                IObjectWrapper iObjectWrapperAsInterface10 = IObjectWrapper.Stub.asInterface(parcel.readStrongBinder());
                IObjectWrapper iObjectWrapperAsInterface11 = IObjectWrapper.Stub.asInterface(parcel.readStrongBinder());
                IObjectWrapper iObjectWrapperAsInterface12 = IObjectWrapper.Stub.asInterface(parcel.readStrongBinder());
                zzbdl.zzh(parcel);
                zzbls zzblsVarZzk = zzk(iObjectWrapperAsInterface10, iObjectWrapperAsInterface11, iObjectWrapperAsInterface12);
                parcel2.writeNoException();
                zzbdl.zze(parcel2, zzblsVarZzk);
                return true;
            case 12:
                IObjectWrapper iObjectWrapperAsInterface13 = IObjectWrapper.Stub.asInterface(parcel.readStrongBinder());
                String string5 = parcel.readString();
                zzbuh zzbuhVarZzf5 = zzbug.zzf(parcel.readStrongBinder());
                int i9 = parcel.readInt();
                zzbdl.zzh(parcel);
                zzcbn zzcbnVarZzl = zzl(iObjectWrapperAsInterface13, string5, zzbuhVarZzf5, i9);
                parcel2.writeNoException();
                zzbdl.zze(parcel2, zzcbnVarZzl);
                return true;
            case 13:
                IObjectWrapper iObjectWrapperAsInterface14 = IObjectWrapper.Stub.asInterface(parcel.readStrongBinder());
                zzr zzrVar4 = (zzr) zzbdl.zzb(parcel, zzr.CREATOR);
                String string6 = parcel.readString();
                zzbuh zzbuhVarZzf6 = zzbug.zzf(parcel.readStrongBinder());
                int i10 = parcel.readInt();
                zzbdl.zzh(parcel);
                zzbu zzbuVarZzm = zzm(iObjectWrapperAsInterface14, zzrVar4, string6, zzbuhVarZzf6, i10);
                parcel2.writeNoException();
                zzbdl.zze(parcel2, zzbuVarZzm);
                return true;
            case 14:
                IObjectWrapper iObjectWrapperAsInterface15 = IObjectWrapper.Stub.asInterface(parcel.readStrongBinder());
                zzbuh zzbuhVarZzf7 = zzbug.zzf(parcel.readStrongBinder());
                int i11 = parcel.readInt();
                zzbdl.zzh(parcel);
                zzcdr zzcdrVarZzn = zzn(iObjectWrapperAsInterface15, zzbuhVarZzf7, i11);
                parcel2.writeNoException();
                zzbdl.zze(parcel2, zzcdrVarZzn);
                return true;
            case 15:
                IObjectWrapper iObjectWrapperAsInterface16 = IObjectWrapper.Stub.asInterface(parcel.readStrongBinder());
                zzbuh zzbuhVarZzf8 = zzbug.zzf(parcel.readStrongBinder());
                int i12 = parcel.readInt();
                zzbdl.zzh(parcel);
                zzbxz zzbxzVarZzo = zzo(iObjectWrapperAsInterface16, zzbuhVarZzf8, i12);
                parcel2.writeNoException();
                zzbdl.zze(parcel2, zzbxzVarZzo);
                return true;
            case 16:
                IObjectWrapper iObjectWrapperAsInterface17 = IObjectWrapper.Stub.asInterface(parcel.readStrongBinder());
                zzbuh zzbuhVarZzf9 = zzbug.zzf(parcel.readStrongBinder());
                int i13 = parcel.readInt();
                zzbpv zzbpvVarZzc = zzbpu.zzc(parcel.readStrongBinder());
                zzbdl.zzh(parcel);
                zzbpy zzbpyVarZzp = zzp(iObjectWrapperAsInterface17, zzbuhVarZzf9, i13, zzbpvVarZzc);
                parcel2.writeNoException();
                zzbdl.zze(parcel2, zzbpyVarZzp);
                return true;
            case 17:
                IObjectWrapper iObjectWrapperAsInterface18 = IObjectWrapper.Stub.asInterface(parcel.readStrongBinder());
                zzbuh zzbuhVarZzf10 = zzbug.zzf(parcel.readStrongBinder());
                int i14 = parcel.readInt();
                zzbdl.zzh(parcel);
                zzdt zzdtVarZzq = zzq(iObjectWrapperAsInterface18, zzbuhVarZzf10, i14);
                parcel2.writeNoException();
                zzbdl.zze(parcel2, zzdtVarZzq);
                return true;
            case 18:
                IObjectWrapper iObjectWrapperAsInterface19 = IObjectWrapper.Stub.asInterface(parcel.readStrongBinder());
                zzbuh zzbuhVarZzf11 = zzbug.zzf(parcel.readStrongBinder());
                int i15 = parcel.readInt();
                zzbdl.zzh(parcel);
                zzch zzchVarZzh = zzh(iObjectWrapperAsInterface19, zzbuhVarZzf11, i15);
                parcel2.writeNoException();
                zzbdl.zze(parcel2, zzchVarZzh);
                return true;
            default:
                return false;
        }
    }
}
