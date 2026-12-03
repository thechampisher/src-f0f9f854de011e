package com.google.android.gms.internal.ads;

import android.app.Activity;
import android.content.Context;
import android.graphics.drawable.Drawable;
import android.os.RemoteException;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import androidx.exifinterface.media.ExifInterface;
import com.google.android.gms.ads.formats.NativeAd;
import com.google.android.gms.dynamic.IObjectWrapper;
import com.google.android.gms.dynamic.ObjectWrapper;
import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdpx {
    static final ImageView.ScaleType zza = ImageView.ScaleType.CENTER_INSIDE;
    private final com.google.android.gms.ads.internal.util.zzg zzb;
    private final zzfkd zzc;
    private final zzdpd zzd;
    private final zzdoy zze;
    private final zzdql zzf;
    private final zzdqt zzg;
    private final Executor zzh;
    private final Executor zzi;
    private final zzbky zzj;
    private final zzdov zzk;

    public zzdpx(com.google.android.gms.ads.internal.util.zzg zzgVar, zzfkd zzfkdVar, zzdpd zzdpdVar, zzdoy zzdoyVar, zzdql zzdqlVar, zzdqt zzdqtVar, Executor executor, Executor executor2, zzdov zzdovVar) {
        this.zzb = zzgVar;
        this.zzc = zzfkdVar;
        this.zzj = zzfkdVar.zzj;
        this.zzd = zzdpdVar;
        this.zze = zzdoyVar;
        this.zzf = zzdqlVar;
        this.zzg = zzdqtVar;
        this.zzh = executor;
        this.zzi = executor2;
        this.zzk = zzdovVar;
    }

    private final boolean zzi(ViewGroup viewGroup, boolean z) {
        View viewZzJ = z ? this.zze.zzJ() : this.zze.zzK();
        if (viewZzJ == null) {
            return false;
        }
        viewGroup.removeAllViews();
        if (viewZzJ.getParent() instanceof ViewGroup) {
            ((ViewGroup) viewZzJ.getParent()).removeView(viewZzJ);
        }
        viewGroup.addView(viewZzJ, ((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzeK)).booleanValue() ? new FrameLayout.LayoutParams(-1, -1, 17) : new FrameLayout.LayoutParams(-2, -2, 17));
        return true;
    }

    public final void zza(final zzdqv zzdqvVar) {
        this.zzh.execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzdpw
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zzf(zzdqvVar);
            }
        });
    }

    public final void zzb(zzdqv zzdqvVar) {
        zzdql zzdqlVar;
        if (zzdqvVar == null || (zzdqlVar = this.zzf) == null || zzdqvVar.zzdA() == null || !this.zzd.zzb()) {
            return;
        }
        try {
            zzdqvVar.zzdA().addView(zzdqlVar.zza());
        } catch (zzcko e) {
            com.google.android.gms.ads.internal.util.zze.zzb("web view can not be obtained", e);
        }
    }

    public final void zzc(zzdqv zzdqvVar) {
        if (zzdqvVar == null) {
            return;
        }
        Context context = zzdqvVar.zzdF().getContext();
        if (com.google.android.gms.ads.internal.util.zzbs.zzi(context, this.zzd.zza)) {
            if (!(context instanceof Activity)) {
                int i = com.google.android.gms.ads.internal.util.zze.zza;
                com.google.android.gms.ads.internal.util.client.zzo.zzd("Activity context is needed for policy validator.");
                return;
            }
            zzdqt zzdqtVar = this.zzg;
            if (zzdqtVar == null || zzdqvVar.zzdA() == null) {
                return;
            }
            try {
                WindowManager windowManager = (WindowManager) context.getSystemService("window");
                windowManager.addView(zzdqtVar.zza(zzdqvVar.zzdA(), windowManager), com.google.android.gms.ads.internal.util.zzbs.zzk());
            } catch (zzcko e) {
                com.google.android.gms.ads.internal.util.zze.zzb("web view can not be obtained", e);
            }
        }
    }

    public final boolean zzd(ViewGroup viewGroup) {
        return zzi(viewGroup, true);
    }

    public final boolean zze(ViewGroup viewGroup) {
        return zzi(viewGroup, false);
    }

    /* JADX WARN: Code duplicated, block: B:80:0x018f  */
    final /* synthetic */ void zzf(zzdqv zzdqvVar) {
        ViewGroup viewGroup;
        View viewZzA;
        final ViewGroup viewGroup2;
        zzblg zzblgVarZza;
        Drawable drawable;
        zzdpd zzdpdVar = this.zzd;
        if (!zzdpdVar.zze() && !zzdpdVar.zzc()) {
            viewGroup = null;
            break;
        }
        String[] strArr = {NativeAd.ASSET_ADCHOICES_CONTAINER_VIEW, "3011"};
        int i = 0;
        while (true) {
            if (i >= 2) {
                viewGroup = null;
                break;
            }
            View viewZzl = zzdqvVar.zzl(strArr[i]);
            if (viewZzl instanceof ViewGroup) {
                viewGroup = (ViewGroup) viewZzl;
                break;
            }
            i++;
        }
        Context context = zzdqvVar.zzdF().getContext();
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-2, -2);
        zzdoy zzdoyVar = this.zze;
        if (zzdoyVar.zzA() != null) {
            viewZzA = zzdoyVar.zzA();
            zzbky zzbkyVar = this.zzj;
            if (zzbkyVar != null && viewGroup == null) {
                zzh(layoutParams, zzbkyVar.zze);
                viewZzA.setLayoutParams(layoutParams);
                viewGroup = null;
            }
        } else if (zzdoyVar.zzz() instanceof zzbkr) {
            zzbkr zzbkrVar = (zzbkr) zzdoyVar.zzz();
            if (viewGroup == null) {
                zzh(layoutParams, zzbkrVar.zzi());
                viewGroup = null;
            }
            View zzbksVar = new zzbks(context, zzbkrVar, layoutParams);
            zzbksVar.setContentDescription((CharSequence) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzeI));
            viewZzA = zzbksVar;
        } else {
            viewZzA = null;
        }
        if (viewZzA != null) {
            if (viewZzA.getParent() instanceof ViewGroup) {
                ((ViewGroup) viewZzA.getParent()).removeView(viewZzA);
            }
            if (viewGroup != null) {
                viewGroup.removeAllViews();
                viewGroup.addView(viewZzA);
            } else {
                com.google.android.gms.ads.formats.zza zzaVar = new com.google.android.gms.ads.formats.zza(zzdqvVar.zzdF().getContext());
                zzaVar.setLayoutParams(new FrameLayout.LayoutParams(-1, -1));
                zzaVar.addView(viewZzA);
                FrameLayout frameLayoutZzdA = zzdqvVar.zzdA();
                if (frameLayoutZzdA != null) {
                    frameLayoutZzdA.addView(zzaVar);
                }
            }
            zzdqvVar.zzh(zzdqvVar.zzm(), viewZzA, true);
        }
        zzgvm zzgvmVar = zzdpt.zza;
        int size = zzgvmVar.size();
        int i2 = 0;
        while (true) {
            if (i2 >= size) {
                viewGroup2 = null;
                break;
            }
            View viewZzl2 = zzdqvVar.zzl((String) zzgvmVar.get(i2));
            i2++;
            if (viewZzl2 instanceof ViewGroup) {
                viewGroup2 = (ViewGroup) viewZzl2;
                break;
            }
        }
        this.zzi.execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzdpv
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zzg(viewGroup2);
            }
        });
        if (viewGroup2 == null) {
            return;
        }
        if (zzi(viewGroup2, true)) {
            if (zzdoyVar.zzT() != null) {
                zzdoyVar.zzT().zzaq(new zzdpu(zzdqvVar, viewGroup2));
                return;
            }
            return;
        }
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzlt)).booleanValue() && zzi(viewGroup2, false)) {
            if (zzdoyVar.zzU() != null) {
                zzdoyVar.zzU().zzaq(new zzdpu(zzdqvVar, viewGroup2));
                return;
            }
            return;
        }
        viewGroup2.removeAllViews();
        View viewZzdF = zzdqvVar.zzdF();
        Context context2 = viewZzdF != null ? viewZzdF.getContext() : null;
        if (context2 == null || (zzblgVarZza = this.zzk.zza()) == null) {
            return;
        }
        try {
            IObjectWrapper iObjectWrapperZzg = zzblgVarZza.zzg();
            if (iObjectWrapperZzg == null || (drawable = (Drawable) ObjectWrapper.unwrap(iObjectWrapperZzg)) == null) {
                return;
            }
            ImageView imageView = new ImageView(context2);
            imageView.setImageDrawable(drawable);
            IObjectWrapper iObjectWrapperZzn = zzdqvVar.zzn();
            if (iObjectWrapperZzn == null) {
                imageView.setScaleType(zza);
            } else if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzhg)).booleanValue()) {
                imageView.setScaleType((ImageView.ScaleType) ObjectWrapper.unwrap(iObjectWrapperZzn));
            } else {
                imageView.setScaleType(zza);
            }
            imageView.setLayoutParams(new FrameLayout.LayoutParams(-1, -1));
            viewGroup2.addView(imageView);
        } catch (RemoteException unused) {
            int i3 = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzi("Could not get main image drawable");
        }
    }

    final /* synthetic */ void zzg(ViewGroup viewGroup) {
        zzdoy zzdoyVar = this.zze;
        if (zzdoyVar.zzJ() != null) {
            boolean z = viewGroup != null;
            if (zzdoyVar.zzx() == 2 || zzdoyVar.zzx() == 1) {
                this.zzb.zzr(this.zzc.zzg, String.valueOf(zzdoyVar.zzx()), z);
            } else if (zzdoyVar.zzx() == 6) {
                com.google.android.gms.ads.internal.util.zzg zzgVar = this.zzb;
                String str = this.zzc.zzg;
                zzgVar.zzr(str, ExifInterface.GPS_MEASUREMENT_2D, z);
                zzgVar.zzr(str, "1", z);
            }
        }
    }

    private static void zzh(RelativeLayout.LayoutParams layoutParams, int i) {
        if (i == 0) {
            layoutParams.addRule(10);
            layoutParams.addRule(9);
        } else if (i == 2) {
            layoutParams.addRule(12);
            layoutParams.addRule(11);
        } else if (i != 3) {
            layoutParams.addRule(10);
            layoutParams.addRule(11);
        } else {
            layoutParams.addRule(12);
            layoutParams.addRule(9);
        }
    }
}
