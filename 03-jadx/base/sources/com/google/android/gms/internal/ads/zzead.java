package com.google.android.gms.internal.ads;

import android.os.RemoteException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzead {
    private final zzbpv zza;

    zzead(zzbpv zzbpvVar) {
        this.zza = zzbpvVar;
    }

    private final void zzs(zzeac zzeacVar) throws RemoteException {
        String strZza = zzeacVar.zza();
        String strConcat = "Dispatching AFMA event on publisher webview: ".concat(strZza);
        int i = com.google.android.gms.ads.internal.util.zze.zza;
        com.google.android.gms.ads.internal.util.client.zzo.zzh(strConcat);
        this.zza.zzb(strZza);
    }

    public final void zza() throws RemoteException {
        zzs(new zzeac("initialize", null));
    }

    public final void zzb(long j) throws RemoteException {
        zzeac zzeacVar = new zzeac("creation", null);
        zzeacVar.zzb(Long.valueOf(j));
        zzeacVar.zzc("nativeObjectCreated");
        zzs(zzeacVar);
    }

    public final void zzc(long j) throws RemoteException {
        zzeac zzeacVar = new zzeac("creation", null);
        zzeacVar.zzb(Long.valueOf(j));
        zzeacVar.zzc("nativeObjectNotCreated");
        zzs(zzeacVar);
    }

    public final void zzd(long j) throws RemoteException {
        zzeac zzeacVar = new zzeac("interstitial", null);
        zzeacVar.zzb(Long.valueOf(j));
        zzeacVar.zzc("onNativeAdObjectNotAvailable");
        zzs(zzeacVar);
    }

    public final void zze(long j) throws RemoteException {
        zzeac zzeacVar = new zzeac("interstitial", null);
        zzeacVar.zzb(Long.valueOf(j));
        zzeacVar.zzc("onAdLoaded");
        zzs(zzeacVar);
    }

    public final void zzf(long j, int i) throws RemoteException {
        zzeac zzeacVar = new zzeac("interstitial", null);
        zzeacVar.zzb(Long.valueOf(j));
        zzeacVar.zzc("onAdFailedToLoad");
        zzeacVar.zzd(Integer.valueOf(i));
        zzs(zzeacVar);
    }

    public final void zzg(long j) throws RemoteException {
        zzeac zzeacVar = new zzeac("interstitial", null);
        zzeacVar.zzb(Long.valueOf(j));
        zzeacVar.zzc("onAdOpened");
        zzs(zzeacVar);
    }

    public final void zzh(long j) throws RemoteException {
        zzeac zzeacVar = new zzeac("interstitial", null);
        zzeacVar.zzb(Long.valueOf(j));
        zzeacVar.zzc("onAdClicked");
        this.zza.zzb(zzeacVar.zza());
    }

    public final void zzi(long j) throws RemoteException {
        zzeac zzeacVar = new zzeac("interstitial", null);
        zzeacVar.zzb(Long.valueOf(j));
        zzeacVar.zzc("onAdClosed");
        zzs(zzeacVar);
    }

    public final void zzj(long j) throws RemoteException {
        zzeac zzeacVar = new zzeac("rewarded", null);
        zzeacVar.zzb(Long.valueOf(j));
        zzeacVar.zzc("onNativeAdObjectNotAvailable");
        zzs(zzeacVar);
    }

    public final void zzk(long j) throws RemoteException {
        zzeac zzeacVar = new zzeac("rewarded", null);
        zzeacVar.zzb(Long.valueOf(j));
        zzeacVar.zzc("onRewardedAdLoaded");
        zzs(zzeacVar);
    }

    public final void zzl(long j, int i) throws RemoteException {
        zzeac zzeacVar = new zzeac("rewarded", null);
        zzeacVar.zzb(Long.valueOf(j));
        zzeacVar.zzc("onRewardedAdFailedToLoad");
        zzeacVar.zzd(Integer.valueOf(i));
        zzs(zzeacVar);
    }

    public final void zzm(long j) throws RemoteException {
        zzeac zzeacVar = new zzeac("rewarded", null);
        zzeacVar.zzb(Long.valueOf(j));
        zzeacVar.zzc("onRewardedAdOpened");
        zzs(zzeacVar);
    }

    public final void zzn(long j, int i) throws RemoteException {
        zzeac zzeacVar = new zzeac("rewarded", null);
        zzeacVar.zzb(Long.valueOf(j));
        zzeacVar.zzc("onRewardedAdFailedToShow");
        zzeacVar.zzd(Integer.valueOf(i));
        zzs(zzeacVar);
    }

    public final void zzo(long j) throws RemoteException {
        zzeac zzeacVar = new zzeac("rewarded", null);
        zzeacVar.zzb(Long.valueOf(j));
        zzeacVar.zzc("onRewardedAdClosed");
        zzs(zzeacVar);
    }

    public final void zzp(long j, zzcbk zzcbkVar) throws RemoteException {
        zzeac zzeacVar = new zzeac("rewarded", null);
        zzeacVar.zzb(Long.valueOf(j));
        zzeacVar.zzc("onUserEarnedReward");
        zzeacVar.zze(zzcbkVar.zze());
        zzeacVar.zzf(Integer.valueOf(zzcbkVar.zzf()));
        zzs(zzeacVar);
    }

    public final void zzq(long j) throws RemoteException {
        zzeac zzeacVar = new zzeac("rewarded", null);
        zzeacVar.zzb(Long.valueOf(j));
        zzeacVar.zzc("onAdImpression");
        zzs(zzeacVar);
    }

    public final void zzr(long j) throws RemoteException {
        zzeac zzeacVar = new zzeac("rewarded", null);
        zzeacVar.zzb(Long.valueOf(j));
        zzeacVar.zzc("onAdClicked");
        zzs(zzeacVar);
    }
}
