package com.google.android.gms.internal.ads;

import androidx.media3.exoplayer.upstream.CmcdConfiguration;
import com.google.android.gms.common.util.Clock;
import com.google.common.util.concurrent.ListenableFuture;
import java.util.concurrent.Executor;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicReference;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzewd implements zzfbp {
    private final AtomicReference zza = new AtomicReference();
    private final AtomicReference zzb = new AtomicReference(false);
    private final Clock zzc;
    private final Executor zzd;
    private final zzfbp zze;
    private final long zzf;
    private final zzdyq zzg;

    public zzewd(zzfbp zzfbpVar, long j, Clock clock, Executor executor, zzdyq zzdyqVar) {
        this.zzc = clock;
        this.zze = zzfbpVar;
        this.zzf = j;
        this.zzd = executor;
        this.zzg = zzdyqVar;
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final ListenableFuture zza() {
        zzewa zzewaVar;
        zzewa zzewaVar2;
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zznj)).booleanValue()) {
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzni)).booleanValue() && !((Boolean) this.zzb.getAndSet(true)).booleanValue()) {
                ScheduledExecutorService scheduledExecutorService = zzcew.zzd;
                Runnable runnable = new Runnable() { // from class: com.google.android.gms.internal.ads.zzewc
                    @Override // java.lang.Runnable
                    public final /* synthetic */ void run() {
                        this.zza.zzc();
                    }
                };
                long j = this.zzf;
                scheduledExecutorService.scheduleWithFixedDelay(runnable, j, j, TimeUnit.MILLISECONDS);
            }
            synchronized (this) {
                AtomicReference atomicReference = this.zza;
                zzewaVar = (zzewa) atomicReference.get();
                if (zzewaVar == null) {
                    zzewa zzewaVar3 = new zzewa(this.zze.zza(), this.zzf, this.zzc);
                    atomicReference.set(zzewaVar3);
                    return zzewaVar3.zza;
                }
                if (!((Boolean) this.zzb.get()).booleanValue() && zzewaVar.zza()) {
                    ListenableFuture listenableFuture = zzewaVar.zza;
                    zzfbp zzfbpVar = this.zze;
                    zzewaVar2 = new zzewa(zzfbpVar.zza(), this.zzf, this.zzc);
                    this.zza.set(zzewaVar2);
                    if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zznk)).booleanValue()) {
                        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zznl)).booleanValue()) {
                            zzdyp zzdypVarZza = this.zzg.zza();
                            zzdypVarZza.zzc("action", "scs");
                            zzdypVarZza.zzc(CmcdConfiguration.KEY_SESSION_ID, String.valueOf(zzfbpVar.zzb()));
                            zzdypVarZza.zzd();
                        }
                        return listenableFuture;
                    }
                    zzewaVar = zzewaVar2;
                }
            }
        } else {
            AtomicReference atomicReference2 = this.zza;
            zzewaVar = (zzewa) atomicReference2.get();
            if (zzewaVar == null || zzewaVar.zza()) {
                zzfbp zzfbpVar2 = this.zze;
                zzewaVar2 = new zzewa(zzfbpVar2.zza(), this.zzf, this.zzc);
                atomicReference2.set(zzewaVar2);
                zzewaVar = zzewaVar2;
            }
        }
        return zzewaVar.zza;
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final int zzb() {
        return this.zze.zzb();
    }

    final /* synthetic */ void zzc() {
        this.zzd.execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzewb
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zzd();
            }
        });
    }

    final /* synthetic */ void zzd() {
        this.zza.set(new zzewa(this.zze.zza(), this.zzf, this.zzc));
    }
}
