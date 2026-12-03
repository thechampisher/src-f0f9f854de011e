package com.google.android.gms.ads.internal;

import android.app.Activity;
import android.content.Context;
import android.view.View;
import android.widget.FrameLayout;
import com.google.android.gms.ads.internal.client.zzbq;
import com.google.android.gms.ads.internal.client.zzbu;
import com.google.android.gms.ads.internal.client.zzch;
import com.google.android.gms.ads.internal.client.zzcn;
import com.google.android.gms.ads.internal.client.zzcy;
import com.google.android.gms.ads.internal.client.zzdt;
import com.google.android.gms.ads.internal.overlay.AdOverlayInfoParcel;
import com.google.android.gms.ads.internal.overlay.zzac;
import com.google.android.gms.ads.internal.overlay.zzag;
import com.google.android.gms.ads.internal.overlay.zzai;
import com.google.android.gms.ads.internal.overlay.zzaj;
import com.google.android.gms.ads.internal.overlay.zzv;
import com.google.android.gms.ads.internal.overlay.zzw;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;
import com.google.android.gms.dynamic.IObjectWrapper;
import com.google.android.gms.dynamic.ObjectWrapper;
import com.google.android.gms.dynamite.descriptors.com.google.android.gms.ads.dynamite.ModuleDescriptor;
import com.google.android.gms.internal.ads.zzbln;
import com.google.android.gms.internal.ads.zzbls;
import com.google.android.gms.internal.ads.zzbpv;
import com.google.android.gms.internal.ads.zzbpy;
import com.google.android.gms.internal.ads.zzbuh;
import com.google.android.gms.internal.ads.zzbxz;
import com.google.android.gms.internal.ads.zzbyg;
import com.google.android.gms.internal.ads.zzcax;
import com.google.android.gms.internal.ads.zzcbn;
import com.google.android.gms.internal.ads.zzcdr;
import com.google.android.gms.internal.ads.zzcmo;
import com.google.android.gms.internal.ads.zzdpr;
import com.google.android.gms.internal.ads.zzdpt;
import com.google.android.gms.internal.ads.zzeah;
import com.google.android.gms.internal.ads.zzeri;
import com.google.android.gms.internal.ads.zzfel;
import com.google.android.gms.internal.ads.zzffz;
import com.google.android.gms.internal.ads.zzfhp;
import com.google.android.gms.internal.ads.zzfjd;
import java.util.HashMap;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public class ClientApi extends zzcn {
    @Override // com.google.android.gms.ads.internal.client.zzco
    public final zzbu zzb(IObjectWrapper iObjectWrapper, com.google.android.gms.ads.internal.client.zzr zzrVar, String str, zzbuh zzbuhVar, int i) {
        Context context = (Context) ObjectWrapper.unwrap(iObjectWrapper);
        zzffz zzffzVarZzj = zzcmo.zza(context, zzbuhVar, i).zzj();
        zzffzVarZzj.zzd(context);
        zzffzVarZzj.zzb(zzrVar);
        zzffzVarZzj.zzc(str);
        return zzffzVarZzj.zza().zza();
    }

    @Override // com.google.android.gms.ads.internal.client.zzco
    public final zzbu zzc(IObjectWrapper iObjectWrapper, com.google.android.gms.ads.internal.client.zzr zzrVar, String str, zzbuh zzbuhVar, int i) {
        Context context = (Context) ObjectWrapper.unwrap(iObjectWrapper);
        zzfhp zzfhpVarZzn = zzcmo.zza(context, zzbuhVar, i).zzn();
        zzfhpVarZzn.zzd(context);
        zzfhpVarZzn.zzb(zzrVar);
        zzfhpVarZzn.zzc(str);
        return zzfhpVarZzn.zza().zza();
    }

    @Override // com.google.android.gms.ads.internal.client.zzco
    public final zzbq zzd(IObjectWrapper iObjectWrapper, String str, zzbuh zzbuhVar, int i) {
        Context context = (Context) ObjectWrapper.unwrap(iObjectWrapper);
        return new zzeri(zzcmo.zza(context, zzbuhVar, i), context, str);
    }

    @Override // com.google.android.gms.ads.internal.client.zzco
    public final zzbln zze(IObjectWrapper iObjectWrapper, IObjectWrapper iObjectWrapper2) {
        return new zzdpt((FrameLayout) ObjectWrapper.unwrap(iObjectWrapper), (FrameLayout) ObjectWrapper.unwrap(iObjectWrapper2), ModuleDescriptor.MODULE_VERSION);
    }

    @Override // com.google.android.gms.ads.internal.client.zzco
    public final zzcax zzf(IObjectWrapper iObjectWrapper, zzbuh zzbuhVar, int i) {
        Context context = (Context) ObjectWrapper.unwrap(iObjectWrapper);
        zzfjd zzfjdVarZzq = zzcmo.zza(context, zzbuhVar, i).zzq();
        zzfjdVarZzq.zzc(context);
        return zzfjdVarZzq.zza().zza();
    }

    @Override // com.google.android.gms.ads.internal.client.zzco
    public final zzbyg zzg(IObjectWrapper iObjectWrapper) {
        Activity activity = (Activity) ObjectWrapper.unwrap(iObjectWrapper);
        AdOverlayInfoParcel adOverlayInfoParcelZza = AdOverlayInfoParcel.zza(activity.getIntent());
        if (adOverlayInfoParcelZza == null) {
            return new zzw(activity);
        }
        int i = adOverlayInfoParcelZza.zzk;
        if (i == 1) {
            return new zzv(activity);
        }
        if (i == 2) {
            return new zzai(activity);
        }
        if (i == 3) {
            return new zzaj(activity);
        }
        if (i != 4) {
            return i != 5 ? new zzw(activity) : new zzag(activity);
        }
        return new zzac(activity, adOverlayInfoParcelZza);
    }

    @Override // com.google.android.gms.ads.internal.client.zzco
    public final zzch zzh(IObjectWrapper iObjectWrapper, zzbuh zzbuhVar, int i) {
        return zzcmo.zza((Context) ObjectWrapper.unwrap(iObjectWrapper), zzbuhVar, i).zzf();
    }

    @Override // com.google.android.gms.ads.internal.client.zzco
    public final zzcy zzi(IObjectWrapper iObjectWrapper, int i) {
        return zzcmo.zza((Context) ObjectWrapper.unwrap(iObjectWrapper), null, i).zze();
    }

    @Override // com.google.android.gms.ads.internal.client.zzco
    @Deprecated
    public final zzbu zzj(IObjectWrapper iObjectWrapper, com.google.android.gms.ads.internal.client.zzr zzrVar, String str, int i) {
        return new zzs((Context) ObjectWrapper.unwrap(iObjectWrapper), zzrVar, str, new VersionInfoParcel(ModuleDescriptor.MODULE_VERSION, i, true, false));
    }

    @Override // com.google.android.gms.ads.internal.client.zzco
    public final zzbls zzk(IObjectWrapper iObjectWrapper, IObjectWrapper iObjectWrapper2, IObjectWrapper iObjectWrapper3) {
        return new zzdpr((View) ObjectWrapper.unwrap(iObjectWrapper), (HashMap) ObjectWrapper.unwrap(iObjectWrapper2), (HashMap) ObjectWrapper.unwrap(iObjectWrapper3));
    }

    @Override // com.google.android.gms.ads.internal.client.zzco
    public final zzcbn zzl(IObjectWrapper iObjectWrapper, String str, zzbuh zzbuhVar, int i) {
        Context context = (Context) ObjectWrapper.unwrap(iObjectWrapper);
        zzfjd zzfjdVarZzq = zzcmo.zza(context, zzbuhVar, i).zzq();
        zzfjdVarZzq.zzc(context);
        zzfjdVarZzq.zzb(str);
        return zzfjdVarZzq.zza().zzb();
    }

    @Override // com.google.android.gms.ads.internal.client.zzco
    public final zzbu zzm(IObjectWrapper iObjectWrapper, com.google.android.gms.ads.internal.client.zzr zzrVar, String str, zzbuh zzbuhVar, int i) {
        Context context = (Context) ObjectWrapper.unwrap(iObjectWrapper);
        zzfel zzfelVarZzl = zzcmo.zza(context, zzbuhVar, i).zzl();
        zzfelVarZzl.zzb(str);
        zzfelVarZzl.zzc(context);
        return zzfelVarZzl.zza().zza();
    }

    @Override // com.google.android.gms.ads.internal.client.zzco
    public final zzcdr zzn(IObjectWrapper iObjectWrapper, zzbuh zzbuhVar, int i) {
        return zzcmo.zza((Context) ObjectWrapper.unwrap(iObjectWrapper), zzbuhVar, i).zzs();
    }

    @Override // com.google.android.gms.ads.internal.client.zzco
    public final zzbxz zzo(IObjectWrapper iObjectWrapper, zzbuh zzbuhVar, int i) {
        return zzcmo.zza((Context) ObjectWrapper.unwrap(iObjectWrapper), zzbuhVar, i).zzu();
    }

    @Override // com.google.android.gms.ads.internal.client.zzco
    public final zzbpy zzp(IObjectWrapper iObjectWrapper, zzbuh zzbuhVar, int i, zzbpv zzbpvVar) {
        Context context = (Context) ObjectWrapper.unwrap(iObjectWrapper);
        zzeah zzeahVarZzA = zzcmo.zza(context, zzbuhVar, i).zzA();
        zzeahVarZzA.zzc(context);
        zzeahVarZzA.zzb(zzbpvVar);
        return zzeahVarZzA.zza().zzb();
    }

    @Override // com.google.android.gms.ads.internal.client.zzco
    public final zzdt zzq(IObjectWrapper iObjectWrapper, zzbuh zzbuhVar, int i) {
        return zzcmo.zza((Context) ObjectWrapper.unwrap(iObjectWrapper), zzbuhVar, i).zzC();
    }
}
