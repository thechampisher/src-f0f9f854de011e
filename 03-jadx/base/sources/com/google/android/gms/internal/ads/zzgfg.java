package com.google.android.gms.internal.ads;

import android.app.Activity;
import android.content.Context;
import android.view.InputEvent;
import android.view.View;
import com.google.common.util.concurrent.ListenableFuture;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.atomic.AtomicReference;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzgfg implements zzged {
    private final zzgcf zza;
    private final zzgfc zzb;
    private final zzgew zzc;
    private final ExecutorService zzd;
    private final zzgph zze;
    private final AtomicReference zzf = new AtomicReference();

    zzgfg(zzgcf zzgcfVar, zzgfc zzgfcVar, zzgew zzgewVar, ExecutorService executorService, zzgph zzgphVar) {
        this.zza = zzgcfVar;
        this.zzb = zzgfcVar;
        this.zzc = zzgewVar;
        this.zzd = executorService;
        this.zze = zzgphVar;
    }

    @Override // com.google.android.gms.internal.ads.zzged
    public final ListenableFuture zza() {
        zzgfc zzgfcVar = this.zzb;
        zzgcf zzgcfVar = this.zza;
        zzhan zzhanVar = (zzhan) zzhav.zzk(zzhan.zzw(zzgfcVar.zzb(zzgcfVar.zzG(), zzgcfVar.zza())), new zzgsa() { // from class: com.google.android.gms.internal.ads.zzgff
            @Override // com.google.android.gms.internal.ads.zzgsa
            public final /* synthetic */ Object apply(Object obj) {
                zzgev zzgevVar = (zzgev) obj;
                this.zza.zzf(zzgevVar);
                return zzgevVar;
            }
        }, zzhbm.zza());
        zzhav.zzr(zzhanVar, new zzgfe(this), this.zzd);
        return zzhanVar;
    }

    public final ListenableFuture zzb(Context context) {
        return ((zzgev) this.zzf.get()).zzc(context);
    }

    public final ListenableFuture zzc(Context context, String str, View view, Activity activity) {
        return ((zzgev) this.zzf.get()).zzd(context, null, view, activity);
    }

    public final ListenableFuture zzd(Context context, String str, View view, Activity activity) {
        return ((zzgev) this.zzf.get()).zze(context, str, view, null);
    }

    public final void zze(InputEvent inputEvent) {
        zzgev zzgevVar = (zzgev) this.zzf.get();
        if (zzgevVar == null) {
            this.zze.zzb(54);
        } else {
            zzgevVar.zzf(inputEvent);
        }
    }

    final /* synthetic */ zzgev zzf(zzgev zzgevVar) {
        this.zzf.set(zzgevVar);
        return zzgevVar;
    }

    final /* synthetic */ zzgew zzg() {
        return this.zzc;
    }

    public final int zzh() {
        zzgev zzgevVar = (zzgev) this.zzf.get();
        if (zzgevVar == null) {
            return 1;
        }
        return zzgevVar.zzg();
    }
}
