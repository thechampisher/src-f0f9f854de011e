package com.google.android.gms.internal.ads;

import android.content.Context;
import android.os.Binder;
import android.os.Build;
import android.os.RemoteException;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;
import com.google.android.gms.common.GoogleApiAvailabilityLight;
import java.util.HashMap;
import java.util.List;
import java.util.concurrent.TimeUnit;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfpm implements Runnable {
    public static Boolean zzb;
    private final Context zze;
    private final VersionInfoParcel zzf;
    private int zzi;
    private final zzdwe zzj;
    private final List zzk;
    private final zzcml zzl;
    private final zzcaq zzn;
    public static final Object zza = new Object();
    private static final Object zzc = new Object();
    private static final Object zzd = new Object();
    private final zzfpq zzg = zzfpt.zzb();
    private String zzh = "";
    private boolean zzm = false;

    public zzfpm(Context context, VersionInfoParcel versionInfoParcel, zzdwe zzdweVar, zzehs zzehsVar, zzcaq zzcaqVar, zzcml zzcmlVar) {
        this.zze = context;
        this.zzf = versionInfoParcel;
        this.zzj = zzdweVar;
        this.zzn = zzcaqVar;
        this.zzl = zzcmlVar;
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzkc)).booleanValue()) {
            this.zzk = com.google.android.gms.ads.internal.util.zzs.zzj();
        } else {
            this.zzk = zzgvm.zzi();
        }
    }

    public static boolean zza() {
        boolean zBooleanValue;
        synchronized (zza) {
            if (zzb == null) {
                if (((Boolean) zzbjo.zzb.zze()).booleanValue()) {
                    zzb = Boolean.valueOf(Math.random() < ((Double) zzbjo.zza.zze()).doubleValue());
                } else {
                    zzb = false;
                }
            }
            zBooleanValue = zzb.booleanValue();
        }
        return zBooleanValue;
    }

    @Override // java.lang.Runnable
    public final void run() {
        byte[] bArrZzaN;
        if (zza()) {
            Object obj = zzc;
            synchronized (obj) {
                if (this.zzg.zza() == 0) {
                    return;
                }
                try {
                    synchronized (obj) {
                        zzfpq zzfpqVar = this.zzg;
                        bArrZzaN = ((zzfpt) zzfpqVar.zzbu()).zzaN();
                        zzfpqVar.zzc();
                    }
                    zzehp zzehpVar = new zzehp((String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzjW), 60000, new HashMap(), bArrZzaN, "application/x-protobuf", false);
                    new zzehr(this.zze, this.zzf.afmaVersion, this.zzn, Binder.getCallingUid(), null).zza(zzehpVar);
                } catch (Exception e) {
                    if ((e instanceof zzedi) && ((zzedi) e).zza() == 3) {
                        return;
                    }
                    com.google.android.gms.ads.internal.zzt.zzh().zzh(e, "CuiMonitor.sendCuiPing");
                }
            }
        }
    }

    public final void zzb(final zzfpc zzfpcVar) {
        zzcew.zza.submit(new Runnable() { // from class: com.google.android.gms.internal.ads.zzfpl
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zzc(zzfpcVar);
            }
        });
    }

    final /* synthetic */ void zzc(zzfpc zzfpcVar) {
        synchronized (zzd) {
            if (!this.zzm) {
                this.zzm = true;
                if (zza()) {
                    try {
                        com.google.android.gms.ads.internal.zzt.zzc();
                        this.zzh = com.google.android.gms.ads.internal.util.zzs.zzr(this.zze);
                    } catch (RemoteException | RuntimeException e) {
                        com.google.android.gms.ads.internal.zzt.zzh().zzg(e, "CuiMonitor.gettingAppIdFromManifest");
                    }
                    this.zzi = GoogleApiAvailabilityLight.getInstance().getApkVersion(this.zze);
                    int iIntValue = ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzjX)).intValue();
                    if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzno)).booleanValue()) {
                        long j = iIntValue;
                        zzcew.zzd.scheduleWithFixedDelay(this, j, j, TimeUnit.MILLISECONDS);
                    } else {
                        long j2 = iIntValue;
                        zzcew.zzd.scheduleAtFixedRate(this, j2, j2, TimeUnit.MILLISECONDS);
                    }
                    if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzkd)).booleanValue()) {
                        this.zzl.zza();
                    }
                }
            }
        }
        if (zza() && zzfpcVar != null) {
            synchronized (zzc) {
                zzfpq zzfpqVar = this.zzg;
                if (zzfpqVar.zza() >= ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzjY)).intValue()) {
                    return;
                }
                zzfpn zzfpnVarZza = zzfpp.zza();
                zzfpnVarZza.zzv(zzfpcVar.zzm());
                zzfpnVarZza.zza(zzfpcVar.zzb());
                zzfpnVarZza.zzb(zzfpcVar.zza());
                zzfpnVarZza.zzw(3);
                zzfpnVarZza.zzd(this.zzf.afmaVersion);
                zzfpnVarZza.zze(this.zzh);
                zzfpnVarZza.zzf(Build.VERSION.RELEASE);
                zzfpnVarZza.zzg(Build.VERSION.SDK_INT);
                zzfpnVarZza.zzx(zzfpcVar.zzo());
                zzfpnVarZza.zzi(zzfpcVar.zzc());
                zzfpnVarZza.zzj(this.zzi);
                zzfpnVarZza.zzy(zzfpcVar.zzn());
                zzfpnVarZza.zzk(zzfpcVar.zzd());
                zzfpnVarZza.zzl(zzfpcVar.zze());
                zzfpnVarZza.zzm(zzfpcVar.zzf());
                zzfpnVarZza.zzn(this.zzj.zzd(zzfpcVar.zzf()));
                zzfpnVarZza.zzo(zzfpcVar.zzg());
                zzfpnVarZza.zzs(zzfpcVar.zzh());
                zzfpnVarZza.zzr(zzfpcVar.zzk());
                zzfpnVarZza.zzp(zzfpcVar.zzi());
                zzfpnVarZza.zzq(zzfpcVar.zzj());
                zzfpnVarZza.zzc(zzfpcVar.zzl());
                if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzkc)).booleanValue()) {
                    zzfpnVarZza.zzh(this.zzk);
                }
                if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzkd)).booleanValue()) {
                    zzcml zzcmlVar = this.zzl;
                    zzigt zzigtVarZzd = zzcmlVar.zzd();
                    String strZzc = zzcmlVar.zzc();
                    if (zzigtVarZzd != null) {
                        zzfpnVarZza.zzt(zzigtVarZzd);
                    }
                    if (strZzc != null) {
                        zzfpnVarZza.zzu(strZzc);
                    }
                }
                zzfpr zzfprVarZza = zzfps.zza();
                zzfprVarZza.zza(zzfpnVarZza);
                zzfpqVar.zzb(zzfprVarZza);
            }
        }
    }
}
