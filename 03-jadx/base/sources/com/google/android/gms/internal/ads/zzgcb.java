package com.google.android.gms.internal.ads;

import android.app.Activity;
import android.content.Context;
import android.view.InputEvent;
import android.view.View;
import com.google.common.util.concurrent.ListenableFuture;
import java.util.List;
import java.util.concurrent.ExecutorService;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzgcb {
    private static final Object zza = new Object();
    private static zzgcb zzb;
    private final zzgbz zzc;

    private zzgcb(Context context, ExecutorService executorService, zzgcf zzgcfVar) {
        zzgcm zzgcmVar = new zzgcm(null);
        zzgcmVar.zzc(context);
        zzgcmVar.zzb(executorService);
        zzgcmVar.zzd(zzgcfVar);
        this.zzc = (zzgbz) ((zzgcl) zzgcmVar.zza()).zzI.zzb();
    }

    public static zzgcb zza(Context context, ExecutorService executorService, zzgcf zzgcfVar) {
        zzgcb zzgcbVar;
        synchronized (zza) {
            if (zzb == null) {
                zzb = new zzgcb(context, executorService, zzgcfVar);
            }
            zzgcbVar = zzb;
        }
        return zzgcbVar;
    }

    public final ListenableFuture zzb() {
        return this.zzc.zza();
    }

    public final String zzc(Context context) {
        return this.zzc.zzb(context);
    }

    public final String zzd(Context context, String str, View view, Activity activity) {
        return this.zzc.zzc(context, null, view, activity);
    }

    public final String zze(Context context, String str, View view, Activity activity) {
        return this.zzc.zzd(context, str, view, null);
    }

    public final void zzf(List list) {
        this.zzc.zze(list);
    }

    public final void zzg(InputEvent inputEvent) {
        this.zzc.zzf(inputEvent);
    }

    public final int zzh() {
        return this.zzc.zzj();
    }
}
