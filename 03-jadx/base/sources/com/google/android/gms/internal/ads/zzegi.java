package com.google.android.gms.internal.ads;

import android.os.Binder;
import com.google.common.util.concurrent.ListenableFuture;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.util.Objects;
import java.util.concurrent.ExecutionException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzegi {
    private final zzhbf zza;
    private final zzefn zzb;
    private final zzilo zzc;

    public zzegi(zzhbf zzhbfVar, zzefn zzefnVar, zzilo zziloVar) {
        this.zza = zzhbfVar;
        this.zzb = zzefnVar;
        this.zzc = zziloVar;
    }

    private final ListenableFuture zzg(final zzcai zzcaiVar, zzefy zzefyVar, final zzefy zzefyVar2, final zzhad zzhadVar) {
        ListenableFuture listenableFutureZzh;
        String str = zzcaiVar.zzd;
        com.google.android.gms.ads.internal.zzt.zzc();
        if (com.google.android.gms.ads.internal.util.zzs.zzF(str)) {
            listenableFutureZzh = zzhav.zzc(new zzefw(1));
        } else {
            listenableFutureZzh = zzhav.zzh(zzefyVar.zza(zzcaiVar), ExecutionException.class, zzegh.zza, this.zza);
        }
        zzhbf zzhbfVar = this.zza;
        return (zzhan) zzhav.zzh((zzhan) zzhav.zzj((zzhan) zzhav.zzj(zzhan.zzw(listenableFutureZzh), zzega.zza, zzhbfVar), zzhadVar, zzhbfVar), zzefw.class, new zzhad() { // from class: com.google.android.gms.internal.ads.zzegb
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) {
                return this.zza.zzc(zzefyVar2, zzcaiVar, zzhadVar, (zzefw) obj);
            }
        }, zzhbfVar);
    }

    public final ListenableFuture zza(final zzcai zzcaiVar) {
        zzhad zzhadVar = new zzhad() { // from class: com.google.android.gms.internal.ads.zzegc
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) {
                String str = new String(zzgym.zza((InputStream) obj), StandardCharsets.UTF_8);
                zzcai zzcaiVar2 = zzcaiVar;
                zzcaiVar2.zzj = str;
                return zzhav.zza(zzcaiVar2);
            }
        };
        final zzefn zzefnVar = this.zzb;
        Objects.requireNonNull(zzefnVar);
        return zzg(zzcaiVar, new zzefy() { // from class: com.google.android.gms.internal.ads.zzefz
            @Override // com.google.android.gms.internal.ads.zzefy
            public final /* synthetic */ ListenableFuture zza(zzcai zzcaiVar2) {
                return zzefnVar.zza(zzcaiVar2);
            }
        }, new zzefy() { // from class: com.google.android.gms.internal.ads.zzegd
            @Override // com.google.android.gms.internal.ads.zzefy
            public final /* synthetic */ ListenableFuture zza(zzcai zzcaiVar2) {
                return this.zza.zzd(zzcaiVar2);
            }
        }, zzhadVar);
    }

    public final ListenableFuture zzb(zzcai zzcaiVar) {
        return zzg(zzcaiVar, new zzefy() { // from class: com.google.android.gms.internal.ads.zzegf
            @Override // com.google.android.gms.internal.ads.zzefy
            public final /* synthetic */ ListenableFuture zza(zzcai zzcaiVar2) {
                return this.zza.zze(zzcaiVar2);
            }
        }, new zzefy() { // from class: com.google.android.gms.internal.ads.zzegg
            @Override // com.google.android.gms.internal.ads.zzefy
            public final /* synthetic */ ListenableFuture zza(zzcai zzcaiVar2) {
                return this.zza.zzf(zzcaiVar2);
            }
        }, zzege.zza);
    }

    final /* synthetic */ ListenableFuture zzc(zzefy zzefyVar, zzcai zzcaiVar, zzhad zzhadVar, zzefw zzefwVar) {
        return zzhav.zzj(zzefyVar.zza(zzcaiVar), zzhadVar, this.zza);
    }

    final /* synthetic */ ListenableFuture zzd(zzcai zzcaiVar) {
        return ((zzehn) this.zzc.zzb()).zzc(zzcaiVar, Binder.getCallingUid());
    }

    final /* synthetic */ ListenableFuture zze(zzcai zzcaiVar) {
        return this.zzb.zzd(zzcaiVar.zzh);
    }

    final /* synthetic */ ListenableFuture zzf(zzcai zzcaiVar) {
        return ((zzehn) this.zzc.zzb()).zzd(zzcaiVar.zzh);
    }
}
