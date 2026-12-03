package com.google.android.gms.internal.ads;

import android.graphics.drawable.Drawable;
import android.os.RemoteException;
import com.google.android.gms.dynamic.IObjectWrapper;
import com.google.android.gms.dynamic.ObjectWrapper;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdog extends zzblf {
    private final zzdoy zza;
    private IObjectWrapper zzb;

    public zzdog(zzdoy zzdoyVar) {
        this.zza = zzdoyVar;
    }

    private static float zzb(IObjectWrapper iObjectWrapper) {
        Drawable drawable;
        if (iObjectWrapper == null || (drawable = (Drawable) ObjectWrapper.unwrap(iObjectWrapper)) == null || drawable.getIntrinsicWidth() == -1 || drawable.getIntrinsicHeight() == -1) {
            return 0.0f;
        }
        return drawable.getIntrinsicWidth() / drawable.getIntrinsicHeight();
    }

    @Override // com.google.android.gms.internal.ads.zzblg
    public final float zze() throws RemoteException {
        zzcmj zzcmjVarZzN;
        int i;
        int i2;
        zzdoy zzdoyVar = this.zza;
        if (zzdoyVar.zzab() != 0.0f) {
            return zzdoyVar.zzab();
        }
        if (zzdoyVar.zzy() != null) {
            try {
                return zzdoyVar.zzy().zzm();
            } catch (RemoteException e) {
                int i3 = com.google.android.gms.ads.internal.util.zze.zza;
                com.google.android.gms.ads.internal.util.client.zzo.zzg("Remote exception getting video controller aspect ratio.", e);
                return 0.0f;
            }
        }
        IObjectWrapper iObjectWrapper = this.zzb;
        if (iObjectWrapper != null) {
            return zzb(iObjectWrapper);
        }
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zznN)).booleanValue() && zzdoyVar.zzU() != null && (zzcmjVarZzN = zzdoyVar.zzU().zzN()) != null && (i = zzcmjVarZzN.zzb) >= 0 && (i2 = zzcmjVarZzN.zza) > 0) {
            return i / i2;
        }
        zzblj zzbljVarZzD = zzdoyVar.zzD();
        if (zzbljVarZzD == null) {
            return 0.0f;
        }
        float fZze = (zzbljVarZzD.zze() == -1 || zzbljVarZzD.zzf() == -1) ? 0.0f : zzbljVarZzD.zze() / zzbljVarZzD.zzf();
        return fZze == 0.0f ? zzb(zzbljVarZzD.zzb()) : fZze;
    }

    @Override // com.google.android.gms.internal.ads.zzblg
    public final void zzf(IObjectWrapper iObjectWrapper) {
        this.zzb = iObjectWrapper;
    }

    @Override // com.google.android.gms.internal.ads.zzblg
    public final IObjectWrapper zzg() throws RemoteException {
        IObjectWrapper iObjectWrapper = this.zzb;
        if (iObjectWrapper != null) {
            return iObjectWrapper;
        }
        zzblj zzbljVarZzD = this.zza.zzD();
        if (zzbljVarZzD == null) {
            return null;
        }
        return zzbljVarZzD.zzb();
    }

    @Override // com.google.android.gms.internal.ads.zzblg
    public final float zzh() throws RemoteException {
        zzdoy zzdoyVar = this.zza;
        if (zzdoyVar.zzy() != null) {
            return zzdoyVar.zzy().zzj();
        }
        return 0.0f;
    }

    @Override // com.google.android.gms.internal.ads.zzblg
    public final float zzi() throws RemoteException {
        zzdoy zzdoyVar = this.zza;
        if (zzdoyVar.zzy() != null) {
            return zzdoyVar.zzy().zzk();
        }
        return 0.0f;
    }

    @Override // com.google.android.gms.internal.ads.zzblg
    public final com.google.android.gms.ads.internal.client.zzea zzj() throws RemoteException {
        return this.zza.zzy();
    }

    @Override // com.google.android.gms.internal.ads.zzblg
    public final boolean zzk() throws RemoteException {
        return this.zza.zzy() != null;
    }

    @Override // com.google.android.gms.internal.ads.zzblg
    public final boolean zzl() throws RemoteException {
        return this.zza.zzV();
    }

    @Override // com.google.android.gms.internal.ads.zzblg
    public final void zzm(zzbmo zzbmoVar) {
        zzdoy zzdoyVar = this.zza;
        if (zzdoyVar.zzy() instanceof zzclf) {
            ((zzclf) zzdoyVar.zzy()).zzv(zzbmoVar);
        }
    }
}
