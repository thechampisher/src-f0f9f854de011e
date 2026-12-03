package com.google.android.gms.internal.ads;

import android.app.Activity;
import android.content.Context;
import android.os.Build;
import android.view.InputEvent;
import android.view.MotionEvent;
import android.view.View;
import com.google.common.util.concurrent.ListenableFuture;
import java.io.File;
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.atomic.AtomicReference;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgkq implements zzgkf {
    private final zzfya zza;
    private final zzgma zzb;
    private final zzgnx zzc;
    private final zzgph zzd;
    private final ExecutorService zze;
    private final AtomicReference zzf = new AtomicReference("2.856415045.-1");

    zzgkq(zzfya zzfyaVar, zzgma zzgmaVar, zzgnx zzgnxVar, zzgph zzgphVar, ExecutorService executorService) {
        this.zza = zzfyaVar;
        this.zzb = zzgmaVar;
        this.zzc = zzgnxVar;
        this.zzd = zzgphVar;
        this.zze = executorService;
    }

    @Override // com.google.android.gms.internal.ads.zzgkf
    public final String zza() {
        return (String) this.zzf.get();
    }

    @Override // com.google.android.gms.internal.ads.zzgkf
    public final ListenableFuture zzb() {
        return (zzhan) zzhav.zzk((zzhan) zzhav.zzk((zzhan) zzhav.zzj((zzhan) zzhav.zzk((zzhan) zzhav.zzg(zzhan.zzw(this.zzb.zzb()), Throwable.class, zzgkp.zza, zzhbm.zza()), new zzgsa() { // from class: com.google.android.gms.internal.ads.zzgkh
            @Override // com.google.android.gms.internal.ads.zzgsa
            public final /* synthetic */ Object apply(Object obj) {
                this.zza.zzh((zzgeu) obj);
                return new Boolean(true);
            }
        }, zzhbm.zza()), new zzhad() { // from class: com.google.android.gms.internal.ads.zzgki
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) {
                return this.zza.zzi((Boolean) obj);
            }
        }, zzhbm.zza()), new zzgsa() { // from class: com.google.android.gms.internal.ads.zzgkj
            @Override // com.google.android.gms.internal.ads.zzgsa
            public final /* synthetic */ Object apply(Object obj) {
                this.zza.zzj((zzfxq) obj);
                return new Boolean(true);
            }
        }, zzhbm.zza()), zzgkk.zza, zzhbm.zza());
    }

    @Override // com.google.android.gms.internal.ads.zzgkf
    public final ListenableFuture zzc(final Context context) {
        return zzhav.zzd(new Callable() { // from class: com.google.android.gms.internal.ads.zzgkl
            @Override // java.util.concurrent.Callable
            public final /* synthetic */ Object call() {
                return this.zza.zzk(context);
            }
        }, this.zze);
    }

    @Override // com.google.android.gms.internal.ads.zzgkf
    public final ListenableFuture zzd(final Context context, String str, final View view, final Activity activity) {
        final String str2 = null;
        return zzhav.zzd(new Callable(context, str2, view, activity) { // from class: com.google.android.gms.internal.ads.zzgkm
            private final /* synthetic */ Context zzb;
            private final /* synthetic */ View zzc;
            private final /* synthetic */ Activity zzd;

            {
                this.zzc = view;
                this.zzd = activity;
            }

            @Override // java.util.concurrent.Callable
            public final /* synthetic */ Object call() {
                return this.zza.zzl(this.zzb, null, this.zzc, this.zzd);
            }
        }, this.zze);
    }

    @Override // com.google.android.gms.internal.ads.zzgkf
    public final ListenableFuture zze(final Context context, final String str, final View view, Activity activity) {
        final Activity activity2 = null;
        return zzhav.zzd(new Callable(context, str, view, activity2) { // from class: com.google.android.gms.internal.ads.zzgkn
            private final /* synthetic */ Context zzb;
            private final /* synthetic */ String zzc;
            private final /* synthetic */ View zzd;

            @Override // java.util.concurrent.Callable
            public final /* synthetic */ Object call() {
                return this.zza.zzm(this.zzb, this.zzc, this.zzd, null);
            }
        }, this.zze);
    }

    @Override // com.google.android.gms.internal.ads.zzgkf
    public final void zzf(InputEvent inputEvent) {
        zzfwk zzfwkVarZzb = this.zza.zzb();
        if (zzfwkVarZzb == null) {
            this.zzd.zzb(15004);
        } else if (inputEvent instanceof MotionEvent) {
            try {
                zzfwkVarZzb.zzd(null, (MotionEvent) inputEvent);
            } catch (zzfxz e) {
                this.zzd.zzd(15005, e);
            }
        }
    }

    @Override // com.google.android.gms.internal.ads.zzgkf
    public final int zzg() {
        return 3;
    }

    final /* synthetic */ boolean zzh(zzgeu zzgeuVar) {
        if (this.zzc.zzb(zzgeuVar) && zzgeuVar != null) {
            return true;
        }
        this.zzd.zzb(15003);
        throw new zzgkg(1);
    }

    final /* synthetic */ ListenableFuture zzi(Boolean bool) {
        return this.zzb.zze();
    }

    final /* synthetic */ boolean zzj(final zzfxq zzfxqVar) {
        if (zzfxqVar == null) {
            throw new zzgkg(3);
        }
        File fileZzb = zzfxqVar.zzb();
        if (Build.VERSION.SDK_INT >= 34) {
            fileZzb.setReadOnly();
        }
        this.zzd.zzf(15002, new Runnable() { // from class: com.google.android.gms.internal.ads.zzgko
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zzn(zzfxqVar);
            }
        });
        return true;
    }

    final /* synthetic */ String zzk(Context context) {
        zzfwk zzfwkVarZzb = this.zza.zzb();
        if (zzfwkVarZzb == null) {
            this.zzd.zzb(15004);
            return "";
        }
        String strZza = zzfwkVarZzb.zza(context, null);
        if (strZza != null) {
            return strZza;
        }
        this.zzd.zzb(15006);
        return "";
    }

    final /* synthetic */ String zzl(Context context, String str, View view, Activity activity) {
        zzfwk zzfwkVarZzb = this.zza.zzb();
        if (zzfwkVarZzb == null) {
            this.zzd.zzb(15004);
            return "";
        }
        String strZzb = zzfwkVarZzb.zzb(context, null, view, activity);
        if (strZzb != null) {
            return strZzb;
        }
        this.zzd.zzb(15007);
        return "";
    }

    final /* synthetic */ String zzm(Context context, String str, View view, Activity activity) {
        zzfwk zzfwkVarZzb = this.zza.zzb();
        if (zzfwkVarZzb == null) {
            this.zzd.zzb(15004);
            return "";
        }
        String strZzc = zzfwkVarZzb.zzc(context, null, str, view, null);
        if (strZzc != null) {
            return strZzc;
        }
        this.zzd.zzb(15008);
        return "";
    }

    final /* synthetic */ void zzn(zzfxq zzfxqVar) {
        if (!this.zza.zza(zzfxqVar)) {
            throw new zzgkg(2);
        }
        AtomicReference atomicReference = this.zzf;
        String strZza = zzfxqVar.zza().zza();
        String.valueOf(strZza);
        atomicReference.set("2.856415045.".concat(String.valueOf(strZza)));
    }
}
