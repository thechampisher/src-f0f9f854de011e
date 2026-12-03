package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutorService;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgfc {
    private final zzilo zza;
    private final zzilo zzb;
    private final zzilo zzc;
    private final ExecutorService zzd;
    private final zzgph zze;
    private final int zzf;

    zzgfc(zzilo zziloVar, zzilo zziloVar2, zzilo zziloVar3, zzgcf zzgcfVar, ExecutorService executorService, zzgph zzgphVar) {
        this.zza = zziloVar;
        this.zzb = zziloVar2;
        this.zzc = zziloVar3;
        this.zzd = executorService;
        this.zze = zzgphVar;
        this.zzf = zzgcfVar.zzH();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: zzf, reason: merged with bridge method [inline-methods] */
    public final ListenableFuture zzd(final int i) {
        return (zzhan) zzhav.zzj(zzhan.zzw(zzhav.zzd(new Callable() { // from class: com.google.android.gms.internal.ads.zzgey
            @Override // java.util.concurrent.Callable
            public final /* synthetic */ Object call() {
                return this.zza.zzc(i);
            }
        }, this.zzd)), zzgez.zza, zzhbm.zza());
    }

    final /* synthetic */ zzgph zza() {
        return this.zze;
    }

    final ListenableFuture zzb(int i, boolean z) {
        ListenableFuture listenableFutureZzd = zzd(i);
        return (!z || i == this.zzf) ? listenableFutureZzd : (zzhan) zzhav.zzj((zzhan) zzhav.zzg(zzhan.zzw(listenableFutureZzd), Throwable.class, zzgfb.zza, zzhbm.zza()), new zzgex(this), zzhbm.zza());
    }

    final /* synthetic */ int zze() {
        return this.zzf;
    }

    final /* synthetic */ zzgev zzc(int i) {
        int i2 = i - 1;
        if (i2 == 1) {
            return (zzgev) this.zza.zzb();
        }
        if (i2 == 2) {
            return (zzgev) this.zzb.zzb();
        }
        if (i2 == 3) {
            return (zzgev) this.zzc.zzb();
        }
        throw new IllegalArgumentException();
    }
}
