package com.google.android.gms.internal.ads;

import android.content.Context;
import android.text.TextUtils;
import com.google.common.util.concurrent.ListenableFuture;
import java.util.Objects;
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutorService;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzglp implements zzgli {
    private final Context zza;
    private final zzilo zzb;
    private final zzglz zzc;
    private final zzgph zzd;
    private final ExecutorService zze;
    private final zzgke zzf;
    private final zzfwh zzg;

    zzglp(Context context, zzilo zziloVar, zzglz zzglzVar, zzgph zzgphVar, ExecutorService executorService, zzgke zzgkeVar, zzfwh zzfwhVar) {
        this.zza = context;
        this.zzb = zziloVar;
        this.zzc = zzglzVar;
        this.zzd = zzgphVar;
        this.zze = executorService;
        this.zzf = zzgkeVar;
        this.zzg = zzfwhVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static zzges zzf(int i) {
        zzger zzgerVarZzd = zzges.zzd();
        zzgerVarZzd.zze(i);
        return (zzges) zzgerVarZzd.zzbu();
    }

    @Override // com.google.android.gms.internal.ads.zzgli
    public final ListenableFuture zza() {
        final zzilo zziloVar = this.zzb;
        Objects.requireNonNull(zziloVar);
        Callable callable = new Callable() { // from class: com.google.android.gms.internal.ads.zzglk
            @Override // java.util.concurrent.Callable
            public final /* synthetic */ Object call() {
                return zziloVar.zzb();
            }
        };
        ExecutorService executorService = this.zze;
        zzhan zzhanVar = (zzhan) zzhav.zzg((zzhan) zzhav.zzk((zzhan) zzhav.zzj((zzhan) zzhav.zzk(zzhan.zzw(zzhav.zzd(callable, executorService)), new zzgsa() { // from class: com.google.android.gms.internal.ads.zzglo
            @Override // com.google.android.gms.internal.ads.zzgsa
            public final /* synthetic */ Object apply(Object obj) {
                this.zza.zzb((zzbcy) obj);
                return new Integer(0);
            }
        }, zzhbm.zza()), new zzhad() { // from class: com.google.android.gms.internal.ads.zzgll
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) {
                return this.zza.zzc((Integer) obj);
            }
        }, zzhbm.zza()), new zzgsa() { // from class: com.google.android.gms.internal.ads.zzglm
            @Override // com.google.android.gms.internal.ads.zzgsa
            public final /* synthetic */ Object apply(Object obj) {
                return this.zza.zzd((zzgeu) obj);
            }
        }, executorService), zzglj.class, zzgln.zza, zzhbm.zza());
        this.zzd.zze(15202, zzhanVar);
        return zzhanVar;
    }

    final /* synthetic */ int zzb(zzbcy zzbcyVar) {
        if (zzfxe.zza(zzbcyVar)) {
            return 0;
        }
        this.zzd.zzc(15204, zzbcyVar.name());
        throw new zzglj(null);
    }

    final /* synthetic */ ListenableFuture zzc(Integer num) {
        return this.zzc.zzb();
    }

    final /* synthetic */ zzges zzd(zzgeu zzgeuVar) {
        String strZza = zzgeuVar.zza().zza();
        String strZzb = zzgeuVar.zza().zzb();
        zzgpf zzgpfVarZza = this.zzd.zza(15203);
        try {
            zzgpfVarZza.zza();
            zzfxv zzfxvVarZza = zzfwq.zza(this.zza, 1, (zzbcy) this.zzb.zzb(), strZza, strZzb, "1", this.zzg);
            zzgpfVarZza.zzc();
            int i = 2;
            if (zzfxvVarZza.zzc == 2) {
                this.zzd.zzb(15208);
                return zzf(4);
            }
            byte[] bArr = zzfxvVarZza.zzb;
            if (bArr == null || bArr.length == 0) {
                this.zzd.zzb(5010);
                return zzf(8);
            }
            try {
                zzbda zzbdaVarZze = zzbda.zze(bArr, zzicn.zzb());
                if (zzbdaVarZze.zza().zza().isEmpty() || zzbdaVarZze.zza().zzb().isEmpty() || zzbdaVarZze.zzc().zzz().length == 0) {
                    this.zzd.zzb(15207);
                } else {
                    if (zzgeuVar.equals(zzgeu.zzg()) || !TextUtils.equals(zzgeuVar.zza().zza(), zzbdaVarZze.zza().zza()) || !TextUtils.equals(zzgeuVar.zza().zzb(), zzbdaVarZze.zza().zzb())) {
                        int i2 = zzfxvVarZza.zzc;
                        if (i2 == 4) {
                            if (!this.zzf.zza(zzbdaVarZze.zzb().zzz())) {
                                this.zzd.zzb(15206);
                                return zzf(12);
                            }
                            i2 = 4;
                        }
                        zzger zzgerVarZzd = zzges.zzd();
                        if (i2 == 2) {
                            i = 4;
                        } else if (i2 != 3) {
                            if (i2 != 4) {
                                i = i2 != 6 ? 1 : 5;
                            } else {
                                i = 3;
                            }
                        }
                        zzgerVarZzd.zze(i);
                        zzget zzgetVarZze = zzgeu.zze();
                        zzgetVarZze.zza(zzbdaVarZze.zza());
                        zzgetVarZze.zzc((zzbcy) this.zzb.zzb());
                        zzgerVarZzd.zza((zzgeu) zzgetVarZze.zzbu());
                        zzgerVarZzd.zzd(zzbdaVarZze.zzb());
                        zzgerVarZzd.zzc(zzbdaVarZze.zzc());
                        return (zzges) zzgerVarZzd.zzbu();
                    }
                    this.zzd.zzb(15209);
                }
                return zzf(11);
            } catch (zzids e) {
                this.zzd.zzd(15205, e);
                return zzf(9);
            } catch (NullPointerException unused) {
                this.zzd.zzb(15210);
                return zzf(10);
            }
        } catch (Throwable th) {
            try {
                zzgpfVarZza.zzb(th);
                throw th;
            } catch (Throwable th2) {
                zzgpfVarZza.zzc();
                throw th2;
            }
        }
    }
}
