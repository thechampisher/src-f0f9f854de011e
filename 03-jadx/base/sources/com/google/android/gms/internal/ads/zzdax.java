package com.google.android.gms.internal.ads;

import android.util.Base64;
import com.google.android.gms.common.util.Clock;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdax implements com.google.android.gms.ads.internal.overlay.zzr {
    private final zzfjv zzc;
    private final zzfjk zzd;
    private final Clock zze;
    private final zzdyq zzf;
    private final ScheduledExecutorService zzg;
    private final Object zzb = new Object();
    final zzfqf zza = zzfqg.zza();
    private boolean zzh = false;
    private boolean zzi = false;

    zzdax(zzfjv zzfjvVar, zzfjk zzfjkVar, Clock clock, zzdyq zzdyqVar, ScheduledExecutorService scheduledExecutorService) {
        this.zzc = zzfjvVar;
        this.zzd = zzfjkVar;
        this.zze = clock;
        this.zzf = zzdyqVar;
        this.zzg = scheduledExecutorService;
    }

    private final void zzn() {
        synchronized (this.zzb) {
            zzdyq zzdyqVar = this.zzf;
            String str = this.zzc.zzb.zzb.zzb;
            String strEncodeToString = Base64.encodeToString(((zzfqg) this.zza.zzbu()).zzaN(), 1);
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzoo)).booleanValue()) {
                zzdyp zzdypVarZza = zzdyqVar.zza();
                zzdypVarZza.zzc("action", "pclma");
                zzdypVarZza.zzc("pclmd", strEncodeToString);
                zzdypVarZza.zzc("gqi", str);
                zzdypVarZza.zzf();
            }
        }
    }

    @Override // com.google.android.gms.ads.internal.overlay.zzr
    public final void zzdT() {
    }

    @Override // com.google.android.gms.ads.internal.overlay.zzr
    public final void zzdU(int i) {
    }

    @Override // com.google.android.gms.ads.internal.overlay.zzr
    public final void zzdo() {
        zzo(3);
    }

    @Override // com.google.android.gms.ads.internal.overlay.zzr
    public final void zzdp() {
        zzo(5);
    }

    @Override // com.google.android.gms.ads.internal.overlay.zzr
    public final void zzdq() {
        zzo(4);
    }

    @Override // com.google.android.gms.ads.internal.overlay.zzr
    public final void zzdv() {
        zzo(7);
    }

    @Override // com.google.android.gms.ads.internal.overlay.zzr
    public final void zzdw() {
        zzo(8);
    }

    @Override // com.google.android.gms.ads.internal.overlay.zzr
    public final void zzdx() {
        zzo(6);
    }

    @Override // com.google.android.gms.ads.internal.overlay.zzr
    public final void zzdy() {
        zzo(9);
    }

    @Override // com.google.android.gms.ads.internal.overlay.zzr
    public final void zzdz() {
        zzo(10);
    }

    @Override // com.google.android.gms.ads.internal.overlay.zzr
    public final void zzh() {
    }

    public final void zzl() {
        synchronized (this.zzb) {
            int i = this.zzd.zzaE;
            if (i > 0 && !this.zzh) {
                this.zza.zzb(this.zze.currentTimeMillis());
                this.zzh = true;
                this.zzg.schedule(new Runnable() { // from class: com.google.android.gms.internal.ads.zzdaw
                    @Override // java.lang.Runnable
                    public final /* synthetic */ void run() {
                        this.zza.zzm();
                    }
                }, i, TimeUnit.MILLISECONDS);
            }
        }
    }

    final /* synthetic */ void zzm() {
        synchronized (this.zzb) {
            if (this.zzi) {
                return;
            }
            this.zzi = true;
            zzn();
        }
    }

    private final void zzo(int i) {
        synchronized (this.zzb) {
            if (!this.zzi && this.zzh) {
                zzfqf zzfqfVar = this.zza;
                zzfox zzfoxVarZza = zzfoy.zza();
                zzfoxVarZza.zzb(i);
                zzfoxVarZza.zza(this.zze.currentTimeMillis());
                zzfqfVar.zza((zzfoy) zzfoxVarZza.zzbu());
                if (i == 10) {
                    zzn();
                    this.zzi = true;
                }
            }
        }
    }
}
