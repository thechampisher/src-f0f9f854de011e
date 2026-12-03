package com.google.android.gms.internal.ads;

import android.app.Activity;
import android.app.Application;
import android.content.Context;
import javax.annotation.ParametersAreNonnullByDefault;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
@ParametersAreNonnullByDefault
public final class zzbeq {
    private final Object zza = new Object();
    private zzbeo zzb = null;
    private boolean zzc = false;

    public final void zza(Context context) {
        synchronized (this.zza) {
            if (!this.zzc) {
                Context applicationContext = context.getApplicationContext();
                if (applicationContext == null) {
                    applicationContext = context;
                }
                Application application = applicationContext instanceof Application ? (Application) applicationContext : null;
                if (application == null) {
                    int i = com.google.android.gms.ads.internal.util.zze.zza;
                    com.google.android.gms.ads.internal.util.client.zzo.zzi("Can not cast Context to Application");
                } else {
                    if (this.zzb == null) {
                        this.zzb = new zzbeo();
                    }
                    this.zzb.zza(application, context);
                    this.zzc = true;
                }
            }
        }
    }

    public final void zzb(zzbep zzbepVar) {
        synchronized (this.zza) {
            if (this.zzb == null) {
                this.zzb = new zzbeo();
            }
            this.zzb.zzb(zzbepVar);
        }
    }

    public final Activity zzd() {
        synchronized (this.zza) {
            zzbeo zzbeoVar = this.zzb;
            if (zzbeoVar == null) {
                return null;
            }
            return zzbeoVar.zzd();
        }
    }

    public final Context zze() {
        synchronized (this.zza) {
            zzbeo zzbeoVar = this.zzb;
            if (zzbeoVar == null) {
                return null;
            }
            return zzbeoVar.zze();
        }
    }

    public final boolean zzf() {
        synchronized (this.zza) {
            zzbeo zzbeoVar = this.zzb;
            if (zzbeoVar == null) {
                return false;
            }
            return zzbeoVar.zzg().get();
        }
    }

    public final void zzg(zzdvz zzdvzVar) {
        synchronized (this.zza) {
            if (this.zzb == null) {
                this.zzb = new zzbeo();
            }
            this.zzb.zzj(zzdvzVar);
        }
    }

    public final void zzc(zzbep zzbepVar) {
        synchronized (this.zza) {
            zzbeo zzbeoVar = this.zzb;
            if (zzbeoVar == null) {
                return;
            }
            zzbeoVar.zzc(zzbepVar);
        }
    }
}
