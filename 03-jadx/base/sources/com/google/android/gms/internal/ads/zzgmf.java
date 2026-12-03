package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;
import java.io.File;
import java.io.IOException;
import java.util.List;
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutorService;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgmf implements zzgma {
    private final zzgdt zza;
    private final zzgdt zzb;
    private final zzgdt zzc;
    private final zzgdt zzd;
    private final zzilo zze;
    private final zzilo zzf;
    private final File zzg;
    private final ExecutorService zzh;
    private final zzgph zzi;

    zzgmf(zzgdt zzgdtVar, zzgdt zzgdtVar2, zzilo zziloVar, zzgdt zzgdtVar3, zzgdt zzgdtVar4, zzilo zziloVar2, File file, ExecutorService executorService, zzgph zzgphVar) {
        this.zza = zzgdtVar;
        this.zzc = zzgdtVar2;
        this.zze = zziloVar;
        this.zzb = zzgdtVar3;
        this.zzd = zzgdtVar4;
        this.zzf = zziloVar2;
        this.zzg = file;
        this.zzh = executorService;
        this.zzi = zzgphVar;
    }

    private final ListenableFuture zzj(byte[] bArr) {
        ListenableFuture listenableFutureZzc = this.zzd.zzc(bArr);
        this.zzi.zze(15305, listenableFutureZzc);
        return listenableFutureZzc;
    }

    private final ListenableFuture zzk(zzgeu zzgeuVar) {
        ListenableFuture listenableFutureZzc = this.zzb.zzc(zzgeuVar);
        this.zzi.zze(15303, listenableFutureZzc);
        return listenableFutureZzc;
    }

    @Override // com.google.android.gms.internal.ads.zzglz
    public final ListenableFuture zza() {
        return zzhav.zzd(new Callable() { // from class: com.google.android.gms.internal.ads.zzgme
            @Override // java.util.concurrent.Callable
            public final /* synthetic */ Object call() {
                return new Boolean(this.zza.zzf());
            }
        }, this.zzh);
    }

    @Override // com.google.android.gms.internal.ads.zzglz
    public final ListenableFuture zzb() {
        ListenableFuture listenableFutureZzb = this.zza.zzb();
        this.zzi.zze(15302, listenableFutureZzb);
        return listenableFutureZzb;
    }

    @Override // com.google.android.gms.internal.ads.zzglz
    public final ListenableFuture zzc(final zzgeu zzgeuVar, byte[] bArr, byte[] bArr2) {
        ListenableFuture listenableFutureZzc = ((zzgdt) this.zzf.zzb()).zzc(bArr);
        this.zzi.zze(15307, listenableFutureZzc);
        return (zzhan) zzhav.zzj(zzhan.zzw(zzhav.zzl(listenableFutureZzc, zzj(bArr2))), new zzhad() { // from class: com.google.android.gms.internal.ads.zzgmd
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) {
                return this.zza.zzi(zzgeuVar, (List) obj);
            }
        }, zzhbm.zza());
    }

    @Override // com.google.android.gms.internal.ads.zzglz
    public final ListenableFuture zzd(final zzgeu zzgeuVar, byte[] bArr) {
        return (zzhan) zzhav.zzj(zzhan.zzw(zzj(bArr)), new zzhad() { // from class: com.google.android.gms.internal.ads.zzgmc
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) {
                return this.zza.zzh(zzgeuVar, (Void) obj);
            }
        }, zzhbm.zza());
    }

    @Override // com.google.android.gms.internal.ads.zzgma
    public final ListenableFuture zze() {
        zzhan zzhanVar = (zzhan) zzhav.zzk(zzhan.zzw(this.zza.zzb()), new zzgsa() { // from class: com.google.android.gms.internal.ads.zzgmb
            @Override // com.google.android.gms.internal.ads.zzgsa
            public final /* synthetic */ Object apply(Object obj) {
                return this.zza.zzg((zzgeu) obj);
            }
        }, zzhbm.zza());
        this.zzi.zze(15314, zzhanVar);
        return zzhanVar;
    }

    final /* synthetic */ boolean zzf() {
        zzgdt zzgdtVar;
        try {
            zzgdt zzgdtVar2 = this.zzb;
            File fileZza = zzgdtVar2.zza();
            if (!fileZza.exists()) {
                zzgdtVar2.zza().delete();
                ((zzgdt) this.zzf.zzb()).zza().delete();
                this.zzd.zza().delete();
                return false;
            }
            File fileZza2 = ((zzgdt) this.zzf.zzb()).zza();
            File fileZza3 = ((zzgdt) this.zze.zzb()).zza();
            try {
                if (fileZza2.exists()) {
                    File parentFile = fileZza3.getParentFile();
                    if (parentFile != null) {
                        zzfxs.zze(parentFile);
                    }
                    zzgyt.zzb(fileZza3);
                    zzgyt.zzc(fileZza2, fileZza3);
                }
                File fileZza4 = this.zzd.zza();
                File fileZza5 = this.zzc.zza();
                try {
                    if (fileZza4.exists()) {
                        zzgyt.zzb(fileZza5);
                        zzgyt.zzc(fileZza4, fileZza5);
                    }
                    File fileZza6 = this.zza.zza();
                    try {
                        if (fileZza.exists()) {
                            zzgyt.zzb(fileZza6);
                            zzgyt.zzc(fileZza, fileZza6);
                        }
                        this.zzb.zza().delete();
                        ((zzgdt) this.zzf.zzb()).zza().delete();
                        this.zzd.zza().delete();
                        return true;
                    } catch (IOException | SecurityException e) {
                        this.zzi.zzd(15313, e);
                        zzgdtVar = this.zzb;
                        zzgdtVar.zza().delete();
                        ((zzgdt) this.zzf.zzb()).zza().delete();
                        this.zzd.zza().delete();
                        return false;
                    }
                } catch (IOException | SecurityException e2) {
                    this.zzi.zzd(15312, e2);
                    zzgdtVar = this.zzb;
                }
            } catch (IOException | SecurityException e3) {
                this.zzi.zzd(15311, e3);
                zzgdtVar = this.zzb;
            }
        } catch (Throwable th) {
            this.zzb.zza().delete();
            ((zzgdt) this.zzf.zzb()).zza().delete();
            this.zzd.zza().delete();
            throw th;
        }
    }

    final /* synthetic */ zzfxq zzg(zzgeu zzgeuVar) {
        if (zzgeuVar == null || zzgeuVar.equals(zzgeu.zzg())) {
            return null;
        }
        zzbdg zzbdgVarZza = zzgeuVar.zza();
        File fileZza = ((zzgdt) this.zze.zzb()).zza();
        zzgdt zzgdtVar = this.zzc;
        return new zzfxq(zzbdgVarZza, fileZza, zzgdtVar.zza(), this.zzg);
    }

    final /* synthetic */ ListenableFuture zzh(zzgeu zzgeuVar, Void r2) {
        return zzk(zzgeuVar);
    }

    final /* synthetic */ ListenableFuture zzi(zzgeu zzgeuVar, List list) {
        return zzk(zzgeuVar);
    }
}
