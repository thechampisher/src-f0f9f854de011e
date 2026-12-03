package com.google.android.gms.internal.ads;

import android.app.Activity;
import android.content.Context;
import android.view.InputEvent;
import android.view.MotionEvent;
import android.view.View;
import com.google.common.util.concurrent.ListenableFuture;
import java.util.Map;
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutorService;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgfl implements zzgev {
    private final ExecutorService zza;
    private final zzilo zzb;
    private final zzilo zzc;
    private final zzgoc zzd;
    private final zzilo zze;
    private final zzimj zzf;
    private final zzgcf zzg;

    zzgfl(ExecutorService executorService, zzilo zziloVar, zzilo zziloVar2, zzgoc zzgocVar, zzilo zziloVar3, zzimj zzimjVar, zzgcf zzgcfVar) {
        this.zza = executorService;
        this.zzb = zziloVar;
        this.zzc = zziloVar2;
        this.zzd = zzgocVar;
        this.zze = zziloVar3;
        this.zzf = zzimjVar;
        this.zzg = zzgcfVar;
    }

    @Override // com.google.android.gms.internal.ads.zzgev
    public final String zza() {
        return "1.856415045";
    }

    @Override // com.google.android.gms.internal.ads.zzgev
    public final ListenableFuture zzb() {
        return zzhav.zzd(new Callable() { // from class: com.google.android.gms.internal.ads.zzgfk
            @Override // java.util.concurrent.Callable
            public final /* synthetic */ Object call() {
                this.zza.zzh();
                return null;
            }
        }, this.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzgev
    public final ListenableFuture zzc(Context context) {
        zzggb zzggbVarZzh = ((zzggb) this.zzf.zzb()).zzh(context);
        zzggbVarZzh.zzd(this.zzd.zzb());
        zzggbVarZzh.zzc(zzaxw.zzj());
        zzggbVarZzh.zzb(zzgdc.QUERY);
        return zzggbVarZzh.zza().zza().zza();
    }

    @Override // com.google.android.gms.internal.ads.zzgev
    public final ListenableFuture zzd(Context context, String str, View view, Activity activity) {
        zzggb zzggbVarZzh = ((zzggb) this.zzf.zzb()).zzh(context);
        zzggbVarZzh.zzg(view);
        zzggbVarZzh.zzf(activity);
        zzggbVarZzh.zze(true != this.zzg.zzh() ? "" : null);
        zzggbVarZzh.zzd(this.zzd.zzc(context, view));
        zzggbVarZzh.zzc(zzaxw.zzj());
        zzggbVarZzh.zzb(zzgdc.VIEW);
        return zzggbVarZzh.zza().zza().zza();
    }

    @Override // com.google.android.gms.internal.ads.zzgev
    public final ListenableFuture zze(Context context, String str, View view, Activity activity) {
        zzilo zziloVar = this.zze;
        Map mapZzd = this.zzd.zzd();
        ((zzgft) zziloVar.zzb()).zzb(mapZzd);
        zzggb zzggbVarZzh = ((zzggb) this.zzf.zzb()).zzh(context);
        zzggbVarZzh.zzg(view);
        zzggbVarZzh.zzf(null);
        zzggbVarZzh.zze(str);
        zzggbVarZzh.zzd(mapZzd);
        zzggbVarZzh.zzb(zzgdc.CLICK);
        zzggbVarZzh.zzc(zzaxw.zzj());
        return zzggbVarZzh.zza().zza().zza();
    }

    @Override // com.google.android.gms.internal.ads.zzgev
    public final void zzf(InputEvent inputEvent) {
        if (inputEvent instanceof MotionEvent) {
            ((zzgft) this.zze.zzb()).zza((MotionEvent) inputEvent);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzgev
    public final int zzg() {
        return 2;
    }

    final /* synthetic */ Void zzh() {
        ((zzgge) this.zzc.zzb()).zza();
        ((zzggx) this.zzb.zzb()).zza();
        return null;
    }
}
