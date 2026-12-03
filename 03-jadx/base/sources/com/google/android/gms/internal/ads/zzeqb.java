package com.google.android.gms.internal.ads;

import android.os.RemoteException;
import com.google.android.gms.ads.AdError;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public class zzeqb extends zzbum {
    private final zzdbu zza;
    private final zzdkb zzb;
    private final zzdco zzc;
    private final zzddd zzd;
    private final zzddi zze;
    private final zzdha zzf;
    private final zzdeh zzg;
    private final zzdkz zzh;
    private final zzdgw zzi;
    private final zzdcj zzj;

    public zzeqb(zzdbu zzdbuVar, zzdkb zzdkbVar, zzdco zzdcoVar, zzddd zzdddVar, zzddi zzddiVar, zzdha zzdhaVar, zzdeh zzdehVar, zzdkz zzdkzVar, zzdgw zzdgwVar, zzdcj zzdcjVar) {
        this.zza = zzdbuVar;
        this.zzb = zzdkbVar;
        this.zzc = zzdcoVar;
        this.zzd = zzdddVar;
        this.zze = zzddiVar;
        this.zzf = zzdhaVar;
        this.zzg = zzdehVar;
        this.zzh = zzdkzVar;
        this.zzi = zzdgwVar;
        this.zzj = zzdcjVar;
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final void zze() {
        this.zza.onAdClicked();
        this.zzb.zzdu();
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final void zzf() {
        this.zzg.zzdU(4);
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final void zzg(int i) {
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final void zzh() {
        this.zzd.zzb();
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final void zzi() {
        this.zzg.zzh();
        this.zzi.zzb();
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final void zzj() {
        this.zze.zzg();
    }

    public void zzk() {
        this.zzc.zza();
        this.zzi.zza();
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final void zzl(String str, String str2) {
        this.zzf.zzb(str, str2);
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final void zzm(zzbma zzbmaVar, String str) {
    }

    public void zzn() {
        this.zzh.zzb();
    }

    public void zzo() {
        this.zzh.zzc();
    }

    public void zzp(zzcbg zzcbgVar) {
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final void zzq() {
        this.zzh.zza();
    }

    public void zzr(zzcbk zzcbkVar) throws RemoteException {
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    @Deprecated
    public final void zzs(int i) throws RemoteException {
        zzy(new com.google.android.gms.ads.internal.client.zze(i, "", AdError.UNDEFINED_DOMAIN, null, null));
    }

    public void zzt() throws RemoteException {
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final void zzu() throws RemoteException {
        this.zzh.zzd();
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final void zzv(String str) {
        zzy(new com.google.android.gms.ads.internal.client.zze(0, str, AdError.UNDEFINED_DOMAIN, null, null));
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final void zzw(int i, String str) {
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final void zzx(com.google.android.gms.ads.internal.client.zze zzeVar) {
    }

    @Override // com.google.android.gms.internal.ads.zzbun
    public final void zzy(com.google.android.gms.ads.internal.client.zze zzeVar) {
        this.zzj.zzc(zzflf.zzc(8, zzeVar));
    }

    public void zzz() throws RemoteException {
    }
}
