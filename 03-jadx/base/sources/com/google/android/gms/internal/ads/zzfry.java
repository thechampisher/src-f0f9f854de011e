package com.google.android.gms.internal.ads;

import android.content.Context;
import android.os.RemoteException;
import com.google.android.gms.ads.internal.ClientApi;
import com.google.android.gms.common.util.Clock;
import com.google.android.gms.dynamic.ObjectWrapper;
import com.google.common.util.concurrent.ListenableFuture;
import java.util.concurrent.ScheduledExecutorService;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfry extends zzftc {
    public zzfry(ClientApi clientApi, Context context, int i, zzfkz zzfkzVar, com.google.android.gms.ads.internal.client.zzfp zzfpVar, com.google.android.gms.ads.internal.client.zzcb zzcbVar, ScheduledExecutorService scheduledExecutorService, zzfnt zzfntVar, zzfrz zzfrzVar, Clock clock) {
        super(clientApi, context, i, zzfkzVar, zzfpVar, zzcbVar, scheduledExecutorService, zzfntVar, zzfrzVar, clock);
    }

    @Override // com.google.android.gms.internal.ads.zzftc
    protected final ListenableFuture zza(Context context) {
        zzbuh zzbuhVarZzd = this.zzd.zzd();
        if (zzbuhVarZzd == null) {
            return zzhav.zzc(new zzfrr(1, "Failed to create an app open ad manager."));
        }
        zzffr zzffrVar = (zzffr) this.zza.zzm(ObjectWrapper.wrap(context), com.google.android.gms.ads.internal.client.zzr.zzd(), this.zze.zza, zzbuhVarZzd, this.zzc);
        if (zzffrVar == null) {
            return zzhav.zzc(new zzfrr(1, "Failed to create an app open ad manager."));
        }
        zzhbo zzhboVarZze = zzhbo.zze();
        try {
            zzy(this.zze.zzc);
            zzfrq zzfrqVar = this.zzf;
            if (zzfrqVar != null) {
                if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzU)).booleanValue()) {
                    zzffrVar.zzL(new zzfsb(zzfrqVar, this.zzi, ((Long) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzX)).longValue()));
                }
            }
            zzffrVar.zzJ(new zzfrx(new zzfsr(this, zzhboVarZze), this.zze.zza));
            zzffrVar.zze(this.zze.zzc);
            return zzhboVarZze;
        } catch (RemoteException e) {
            com.google.android.gms.ads.internal.util.client.zzo.zzj("Failed to load app open ad.", e);
            return zzhav.zzc(new zzfrr(1, "remote exception"));
        }
    }

    @Override // com.google.android.gms.internal.ads.zzftc
    protected final long zzb() {
        return ((Long) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzT)).longValue();
    }

    @Override // com.google.android.gms.internal.ads.zzftc
    protected final /* bridge */ /* synthetic */ com.google.android.gms.ads.internal.client.zzdx zzc(Object obj) {
        try {
            return ((zzbfo) obj).zzg();
        } catch (RemoteException e) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zze("Failed to get response info for the app open ad.", e);
            return null;
        }
    }

    public zzfry(String str, ClientApi clientApi, Context context, int i, zzfkz zzfkzVar, com.google.android.gms.ads.internal.client.zzfp zzfpVar, com.google.android.gms.ads.internal.client.zzce zzceVar, ScheduledExecutorService scheduledExecutorService, zzfnt zzfntVar, zzfrz zzfrzVar, Clock clock, zzfrq zzfrqVar) {
        super(str, clientApi, context, i, zzfkzVar, zzfpVar, zzceVar, scheduledExecutorService, zzfntVar, zzfrzVar, clock, zzfrqVar);
    }
}
