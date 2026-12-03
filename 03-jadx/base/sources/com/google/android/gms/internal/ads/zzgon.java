package com.google.android.gms.internal.ads;

import android.content.Context;
import android.view.View;
import com.google.common.util.concurrent.ListenableFuture;
import java.util.Map;
import java.util.concurrent.Callable;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzgon implements zzgoe, zzged {
    private final Context zza;
    private final zzgph zzb;
    private final zzhbf zzc;
    private final zzgcf zzd;
    private final AtomicBoolean zze = new AtomicBoolean(false);
    private ListenableFuture zzf = zzhav.zza(null);

    zzgon(Context context, zzgph zzgphVar, zzhbf zzhbfVar, zzgcf zzgcfVar) {
        this.zza = context;
        this.zzb = zzgphVar;
        this.zzc = zzhbfVar;
        this.zzd = zzgcfVar;
    }

    @Override // com.google.android.gms.internal.ads.zzged
    public final ListenableFuture zza() {
        return (this.zze.getAndSet(true) || !this.zzd.zze()) ? zzhav.zzb() : this.zzc.submit(new Runnable() { // from class: com.google.android.gms.internal.ads.zzgom
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zze();
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzgoe
    public final void zzb(Map map) {
        map.put("gs", this.zzf);
    }

    @Override // com.google.android.gms.internal.ads.zzgoe
    public final void zzc(Map map, Context context, View view) {
        map.put("gs", this.zzf);
    }

    @Override // com.google.android.gms.internal.ads.zzgoe
    public final void zzd(Map map) {
        map.put("gs", this.zzf);
    }

    final /* synthetic */ void zze() {
        ListenableFuture listenableFutureSubmit = this.zzc.submit(new Callable() { // from class: com.google.android.gms.internal.ads.zzgol
            @Override // java.util.concurrent.Callable
            public final /* synthetic */ Object call() {
                return this.zza.zzf();
            }
        });
        this.zzb.zze(53, listenableFutureSubmit);
        this.zzf = listenableFutureSubmit;
    }

    final /* synthetic */ zzaxw zzf() {
        Context context = this.zza;
        try {
            return zzfwo.zza(context, context.getPackageName(), Integer.toString(context.getPackageManager().getPackageInfo(context.getPackageName(), 0).versionCode));
        } catch (Throwable unused) {
            return null;
        }
    }
}
