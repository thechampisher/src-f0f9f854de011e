package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutorService;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgng implements zzgma {
    private final zzgkd zza;
    private final ExecutorService zzb;
    private final zzgph zzc;

    zzgng(zzgkd zzgkdVar, ExecutorService executorService, zzgph zzgphVar) {
        this.zza = zzgkdVar;
        this.zzb = executorService;
        this.zzc = zzgphVar;
    }

    @Override // com.google.android.gms.internal.ads.zzglz
    public final ListenableFuture zza() {
        return zzhav.zza(true);
    }

    @Override // com.google.android.gms.internal.ads.zzglz
    public final ListenableFuture zzb() {
        ListenableFuture listenableFutureZzd = zzhav.zzd(new Callable() { // from class: com.google.android.gms.internal.ads.zzgnf
            @Override // java.util.concurrent.Callable
            public final /* synthetic */ Object call() {
                return this.zza.zzf();
            }
        }, this.zzb);
        this.zzc.zze(15302, listenableFutureZzd);
        return listenableFutureZzd;
    }

    @Override // com.google.android.gms.internal.ads.zzglz
    public final ListenableFuture zzc(final zzgeu zzgeuVar, final byte[] bArr, final byte[] bArr2) {
        ListenableFuture listenableFutureZzd = zzhav.zzd(new Callable() { // from class: com.google.android.gms.internal.ads.zzgne
            @Override // java.util.concurrent.Callable
            public final /* synthetic */ Object call() {
                this.zza.zzi(zzgeuVar, bArr, bArr2);
                return null;
            }
        }, this.zzb);
        this.zzc.zze(15321, listenableFutureZzd);
        return listenableFutureZzd;
    }

    @Override // com.google.android.gms.internal.ads.zzglz
    public final ListenableFuture zzd(final zzgeu zzgeuVar, final byte[] bArr) {
        ListenableFuture listenableFutureZzd = zzhav.zzd(new Callable() { // from class: com.google.android.gms.internal.ads.zzgnd
            @Override // java.util.concurrent.Callable
            public final /* synthetic */ Object call() {
                this.zza.zzh(zzgeuVar, bArr);
                return null;
            }
        }, this.zzb);
        this.zzc.zze(15305, listenableFutureZzd);
        return listenableFutureZzd;
    }

    @Override // com.google.android.gms.internal.ads.zzgma
    public final ListenableFuture zze() {
        ListenableFuture listenableFutureZzd = zzhav.zzd(new Callable() { // from class: com.google.android.gms.internal.ads.zzgnc
            @Override // java.util.concurrent.Callable
            public final /* synthetic */ Object call() {
                return this.zza.zzg();
            }
        }, this.zzb);
        this.zzc.zze(15314, listenableFutureZzd);
        return listenableFutureZzd;
    }

    final /* synthetic */ zzgeu zzf() {
        zzgeu zzgeuVarZzc = this.zza.zzc(1);
        return zzgeuVarZzc == null ? zzgeu.zzg() : zzgeuVarZzc;
    }

    final /* synthetic */ zzfxq zzg() {
        return this.zza.zzb(1);
    }

    final /* synthetic */ Void zzh(zzgeu zzgeuVar, byte[] bArr) {
        this.zza.zza(zzgeuVar, null, bArr);
        return null;
    }

    final /* synthetic */ Void zzi(zzgeu zzgeuVar, byte[] bArr, byte[] bArr2) {
        this.zza.zza(zzgeuVar, bArr, bArr2);
        return null;
    }
}
