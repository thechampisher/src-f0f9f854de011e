package com.google.android.gms.internal.ads;

import android.content.Context;
import android.os.RemoteException;
import android.text.TextUtils;
import android.view.View;
import android.view.ViewGroup;
import androidx.collection.ArrayMap;
import androidx.collection.SimpleArrayMap;
import com.google.android.gms.ads.nativead.NativeCustomFormatAd;
import com.google.android.gms.dynamic.IObjectWrapper;
import com.google.android.gms.dynamic.ObjectWrapper;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdtl extends zzblz {
    private final Context zza;
    private final zzdoy zzb;
    private zzdpx zzc;
    private zzdot zzd;

    public zzdtl(Context context, zzdoy zzdoyVar, zzdpx zzdpxVar, zzdot zzdotVar) {
        this.zza = context;
        this.zzb = zzdoyVar;
        this.zzc = zzdpxVar;
        this.zzd = zzdotVar;
    }

    final /* synthetic */ zzdot zzc() {
        return this.zzd;
    }

    @Override // com.google.android.gms.internal.ads.zzbma
    public final String zze(String str) {
        return (String) this.zzb.zzad().get(str);
    }

    @Override // com.google.android.gms.internal.ads.zzbma
    public final zzblj zzf(String str) {
        return (zzblj) this.zzb.zzaa().get(str);
    }

    @Override // com.google.android.gms.internal.ads.zzbma
    public final List zzg() {
        try {
            zzdoy zzdoyVar = this.zzb;
            SimpleArrayMap simpleArrayMapZzaa = zzdoyVar.zzaa();
            SimpleArrayMap simpleArrayMapZzad = zzdoyVar.zzad();
            String[] strArr = new String[simpleArrayMapZzaa.getSize() + simpleArrayMapZzad.getSize()];
            int i = 0;
            for (int i2 = 0; i2 < simpleArrayMapZzaa.getSize(); i2++) {
                strArr[i] = (String) simpleArrayMapZzaa.keyAt(i2);
                i++;
            }
            for (int i3 = 0; i3 < simpleArrayMapZzad.getSize(); i3++) {
                strArr[i] = (String) simpleArrayMapZzad.keyAt(i3);
                i++;
            }
            return Arrays.asList(strArr);
        } catch (NullPointerException e) {
            com.google.android.gms.ads.internal.zzt.zzh().zzg(e, "InternalNativeCustomTemplateAdShim.getAvailableAssetNames");
            return new ArrayList();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbma
    public final String zzh() {
        return this.zzb.zzS();
    }

    @Override // com.google.android.gms.internal.ads.zzbma
    public final void zzi(String str) {
        zzdot zzdotVar = this.zzd;
        if (zzdotVar != null) {
            zzdotVar.zza(str);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbma
    public final void zzj() {
        zzdot zzdotVar = this.zzd;
        if (zzdotVar != null) {
            zzdotVar.zzb();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbma
    public final com.google.android.gms.ads.internal.client.zzea zzk() {
        return this.zzb.zzy();
    }

    @Override // com.google.android.gms.internal.ads.zzbma
    public final void zzl() {
        zzdot zzdotVar = this.zzd;
        if (zzdotVar != null) {
            zzdotVar.zzd();
        }
        this.zzd = null;
        this.zzc = null;
    }

    @Override // com.google.android.gms.internal.ads.zzbma
    public final IObjectWrapper zzm() {
        return ObjectWrapper.wrap(this.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzbma
    public final boolean zzn(IObjectWrapper iObjectWrapper) {
        zzdpx zzdpxVar;
        Object objUnwrap = ObjectWrapper.unwrap(iObjectWrapper);
        if (!(objUnwrap instanceof ViewGroup) || (zzdpxVar = this.zzc) == null || !zzdpxVar.zzd((ViewGroup) objUnwrap)) {
            return false;
        }
        this.zzb.zzT().zzaq(new zzdtk(this, NativeCustomFormatAd.ASSET_NAME_VIDEO));
        return true;
    }

    @Override // com.google.android.gms.internal.ads.zzbma
    public final boolean zzo() {
        zzdot zzdotVar = this.zzd;
        if (zzdotVar != null && !zzdotVar.zzM()) {
            return false;
        }
        zzdoy zzdoyVar = this.zzb;
        return zzdoyVar.zzW() != null && zzdoyVar.zzT() == null;
    }

    @Override // com.google.android.gms.internal.ads.zzbma
    public final boolean zzp() {
        zzdoy zzdoyVar = this.zzb;
        zzeks zzeksVarZzZ = zzdoyVar.zzZ();
        if (zzeksVarZzZ == null) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzi("Trying to start OMID session before creation.");
            return false;
        }
        com.google.android.gms.ads.internal.zzt.zzu().zze(zzeksVarZzZ.zza());
        if (zzdoyVar.zzW() == null) {
            return true;
        }
        zzdoyVar.zzW().zze("onSdkLoaded", new ArrayMap());
        return true;
    }

    @Override // com.google.android.gms.internal.ads.zzbma
    public final void zzq(IObjectWrapper iObjectWrapper) {
        zzdot zzdotVar;
        Object objUnwrap = ObjectWrapper.unwrap(iObjectWrapper);
        if (!(objUnwrap instanceof View) || this.zzb.zzZ() == null || (zzdotVar = this.zzd) == null) {
            return;
        }
        zzdotVar.zzN((View) objUnwrap);
    }

    @Override // com.google.android.gms.internal.ads.zzbma
    public final void zzr() {
        try {
            String strZzac = this.zzb.zzac();
            if (Objects.equals(strZzac, "Google")) {
                int i = com.google.android.gms.ads.internal.util.zze.zza;
                com.google.android.gms.ads.internal.util.client.zzo.zzi("Illegal argument specified for omid partner name.");
            } else if (TextUtils.isEmpty(strZzac)) {
                int i2 = com.google.android.gms.ads.internal.util.zze.zza;
                com.google.android.gms.ads.internal.util.client.zzo.zzi("Not starting OMID session. OM partner name has not been configured.");
            } else {
                zzdot zzdotVar = this.zzd;
                if (zzdotVar != null) {
                    zzdotVar.zzL(strZzac, false);
                }
            }
        } catch (NullPointerException e) {
            com.google.android.gms.ads.internal.zzt.zzh().zzg(e, "InternalNativeCustomTemplateAdShim.initializeDisplayOpenMeasurement");
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbma
    public final zzblg zzs() throws RemoteException {
        try {
            return this.zzd.zzP().zza();
        } catch (NullPointerException e) {
            com.google.android.gms.ads.internal.zzt.zzh().zzg(e, "InternalNativeCustomTemplateAdShim.getMediaContent");
            return null;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbma
    public final boolean zzt(IObjectWrapper iObjectWrapper) {
        zzdpx zzdpxVar;
        Object objUnwrap = ObjectWrapper.unwrap(iObjectWrapper);
        if (!(objUnwrap instanceof ViewGroup) || (zzdpxVar = this.zzc) == null || !zzdpxVar.zze((ViewGroup) objUnwrap)) {
            return false;
        }
        this.zzb.zzU().zzaq(new zzdtk(this, NativeCustomFormatAd.ASSET_NAME_VIDEO));
        return true;
    }
}
