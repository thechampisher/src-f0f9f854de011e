package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;
import java.util.List;
import java.util.concurrent.ExecutorService;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgnm implements zzgni {
    private final zzgdt zza;
    private final zzgdt zzb;
    private final zzilo zzc;
    private final zzgph zzd;
    private final ExecutorService zze;

    zzgnm(zzgdt zzgdtVar, zzgdt zzgdtVar2, zzilo zziloVar, ExecutorService executorService, zzgph zzgphVar) {
        this.zza = zzgdtVar;
        this.zzb = zzgdtVar2;
        this.zzc = zziloVar;
        this.zzd = zzgphVar;
        this.zze = executorService;
    }

    private final ListenableFuture zzi(zzgeu zzgeuVar) {
        ListenableFuture listenableFutureZzc = this.zza.zzc(zzgeuVar);
        this.zzd.zze(20303, listenableFutureZzc);
        return listenableFutureZzc;
    }

    private final ListenableFuture zzj(byte[] bArr) {
        ListenableFuture listenableFutureZzc = this.zzb.zzc(bArr);
        this.zzd.zze(20305, listenableFutureZzc);
        return listenableFutureZzc;
    }

    @Override // com.google.android.gms.internal.ads.zzglz
    public final ListenableFuture zza() {
        return zzhav.zza(true);
    }

    @Override // com.google.android.gms.internal.ads.zzglz
    public final ListenableFuture zzb() {
        ListenableFuture listenableFutureZzb = this.zza.zzb();
        this.zzd.zze(20302, listenableFutureZzb);
        return listenableFutureZzb;
    }

    @Override // com.google.android.gms.internal.ads.zzglz
    public final ListenableFuture zzc(final zzgeu zzgeuVar, byte[] bArr, byte[] bArr2) {
        ListenableFuture listenableFutureZzc = ((zzgdt) this.zzc.zzb()).zzc(bArr);
        this.zzd.zze(20307, listenableFutureZzc);
        return (zzhan) zzhav.zzj(zzhan.zzw(zzhav.zzl(listenableFutureZzc, zzj(bArr2))), new zzhad() { // from class: com.google.android.gms.internal.ads.zzgnk
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) {
                return this.zza.zzh(zzgeuVar, (List) obj);
            }
        }, zzhbm.zza());
    }

    @Override // com.google.android.gms.internal.ads.zzglz
    public final ListenableFuture zzd(final zzgeu zzgeuVar, byte[] bArr) {
        return (zzhan) zzhav.zzj(zzhan.zzw(zzj(bArr)), new zzhad() { // from class: com.google.android.gms.internal.ads.zzgnj
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) {
                return this.zza.zzg(zzgeuVar, (Void) obj);
            }
        }, zzhbm.zza());
    }

    @Override // com.google.android.gms.internal.ads.zzgni
    public final ListenableFuture zze() {
        ListenableFuture listenableFutureZzb = this.zzb.zzb();
        this.zzd.zze(20304, listenableFutureZzb);
        return listenableFutureZzb;
    }

    @Override // com.google.android.gms.internal.ads.zzgni
    public final ListenableFuture zzf() {
        ListenableFuture listenableFutureZzd = zzhav.zzd(zzgnl.zza, this.zze);
        this.zzd.zze(20312, listenableFutureZzd);
        return listenableFutureZzd;
    }

    final /* synthetic */ ListenableFuture zzg(zzgeu zzgeuVar, Void r2) {
        return zzi(zzgeuVar);
    }

    final /* synthetic */ ListenableFuture zzh(zzgeu zzgeuVar, List list) {
        return zzi(zzgeuVar);
    }
}
