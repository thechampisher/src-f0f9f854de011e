package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgjs {
    private final zzgnx zza;
    private final zzgli zzb;
    private final zzglz zzc;
    private final zzgph zzd;
    private final zzgdl zze;
    private final boolean zzf;
    private final long zzg;
    private final long zzh;

    zzgjs(zzgnx zzgnxVar, zzgli zzgliVar, zzglz zzglzVar, zzgph zzgphVar, zzgdl zzgdlVar, boolean z, long j, long j2) {
        this.zza = zzgnxVar;
        this.zzb = zzgliVar;
        this.zzc = zzglzVar;
        this.zzd = zzgphVar;
        this.zze = zzgdlVar;
        this.zzf = z;
        this.zzg = j;
        this.zzh = j2;
    }

    private final ListenableFuture zzh(final int i) {
        zzhan zzhanVar = (zzhan) zzhav.zzg((zzhan) zzhav.zzg((zzhan) zzhav.zzg((zzhan) zzhav.zzk((zzhan) zzhav.zzj((zzhan) zzhav.zzk(zzhan.zzw(this.zzb.zza()), new zzgsa() { // from class: com.google.android.gms.internal.ads.zzgjj
            @Override // com.google.android.gms.internal.ads.zzgsa
            public final /* synthetic */ Object apply(Object obj) {
                zzges zzgesVar = (zzges) obj;
                this.zza.zzd(zzgesVar);
                return zzgesVar;
            }
        }, zzhbm.zza()), new zzhad() { // from class: com.google.android.gms.internal.ads.zzgjk
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) {
                return this.zza.zze((zzges) obj);
            }
        }, zzhbm.zza()), zzgjl.zza, zzhbm.zza()), zzgje.class, zzgjm.zza, zzhbm.zza()), zzgjf.class, zzgjn.zza, zzhbm.zza()), zzgjd.class, new zzgsa() { // from class: com.google.android.gms.internal.ads.zzgjo
            @Override // com.google.android.gms.internal.ads.zzgsa
            public final /* synthetic */ Object apply(Object obj) {
                return this.zza.zzf(i, (zzgjd) obj);
            }
        }, zzhbm.zza());
        this.zzd.zze(1002, zzhanVar);
        return zzhanVar;
    }

    final void zza(long j) {
        if (j > 0) {
            this.zze.zza(new Runnable() { // from class: com.google.android.gms.internal.ads.zzgjq
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzb();
                }
            }, j);
        } else {
            zzb();
        }
    }

    final ListenableFuture zzb() {
        zzhan zzhanVar = (zzhan) zzhav.zzg(zzhan.zzw(this.zzc.zzb()), Throwable.class, zzgjh.zza, zzhbm.zza());
        final zzgnx zzgnxVar = this.zza;
        Objects.requireNonNull(zzgnxVar);
        return (zzhan) zzhav.zzj((zzhan) zzhav.zzk(zzhanVar, new zzgsa() { // from class: com.google.android.gms.internal.ads.zzgjg
            @Override // com.google.android.gms.internal.ads.zzgsa
            public final /* synthetic */ Object apply(Object obj) {
                return new Boolean(zzgnxVar.zza((zzgeu) obj));
            }
        }, zzhbm.zza()), new zzhad() { // from class: com.google.android.gms.internal.ads.zzgji
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) {
                return this.zza.zzc((Boolean) obj);
            }
        }, zzhbm.zza());
    }

    final /* synthetic */ ListenableFuture zzc(Boolean bool) {
        if (bool.booleanValue()) {
            return zzh(0);
        }
        this.zzd.zzb(1003);
        return zzhav.zza(zzgjr.RESULT_NOOP_LOCAL_PROGRAM_STILL_VALID);
    }

    final /* synthetic */ zzges zzd(zzges zzgesVar) {
        int iZzj = zzgesVar.zzj() - 1;
        if (iZzj == 1 || iZzj == 2) {
            return zzgesVar;
        }
        if (iZzj == 3) {
            zzgph zzgphVar = this.zzd;
            int iZzj2 = zzgesVar.zzj() - 1;
            StringBuilder sb = new StringBuilder(String.valueOf(iZzj2).length());
            sb.append(iZzj2);
            zzgphVar.zzc(1004, sb.toString());
            throw new zzgjf(zzgesVar.zzj() - 1);
        }
        if (iZzj != 12) {
            zzgph zzgphVar2 = this.zzd;
            int iZzj3 = zzgesVar.zzj() - 1;
            StringBuilder sb2 = new StringBuilder(String.valueOf(iZzj3).length());
            sb2.append(iZzj3);
            zzgphVar2.zzc(1005, sb2.toString());
            throw new zzgje(zzgesVar.zzj() - 1);
        }
        zzgph zzgphVar3 = this.zzd;
        int iZzj4 = zzgesVar.zzj() - 1;
        StringBuilder sb3 = new StringBuilder(String.valueOf(iZzj4).length());
        sb3.append(iZzj4);
        zzgphVar3.zzc(1005, sb3.toString());
        throw new zzgjd(zzgesVar.zzj() - 1);
    }

    final /* synthetic */ ListenableFuture zze(zzges zzgesVar) {
        if (zzgesVar.zzj() == 2) {
            return this.zzc.zzd(zzgesVar.zza(), zzgesVar.zzb().zzz());
        }
        if (zzgesVar.zzj() == 3) {
            return this.zzc.zzc(zzgesVar.zza(), zzgesVar.zzc().zzz(), zzgesVar.zzb().zzz());
        }
        throw new AssertionError("Unreachable");
    }

    final /* synthetic */ zzgjr zzf(final int i, zzgjd zzgjdVar) {
        if (this.zzf && i < this.zzg) {
            this.zze.zza(new Runnable() { // from class: com.google.android.gms.internal.ads.zzgjp
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzg(i);
                }
            }, this.zzh * ((long) Math.pow(2.0d, i)));
        }
        return zzgjr.RESULT_FAILURE_FETCHER_HTTP_RUNTIME_EXCEPTION;
    }

    final /* synthetic */ void zzg(int i) {
        zzh(i + 1);
    }
}
