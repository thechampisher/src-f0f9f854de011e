package com.google.android.gms.internal.ads;

import android.os.RemoteException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public class zzepa extends zzeqb {
    private final zzdkm zza;

    public zzepa(zzdbu zzdbuVar, zzdkb zzdkbVar, zzdco zzdcoVar, zzddd zzdddVar, zzddi zzddiVar, zzdcj zzdcjVar, zzdha zzdhaVar, zzdkz zzdkzVar, zzdeh zzdehVar, zzdkm zzdkmVar, zzdgw zzdgwVar) {
        super(zzdbuVar, zzdkbVar, zzdcoVar, zzdddVar, zzddiVar, zzdhaVar, zzdehVar, zzdkzVar, zzdgwVar, zzdcjVar);
        this.zza = zzdkmVar;
    }

    @Override // com.google.android.gms.internal.ads.zzeqb, com.google.android.gms.internal.ads.zzbun
    public final void zzn() {
        this.zza.zzc();
    }

    @Override // com.google.android.gms.internal.ads.zzeqb, com.google.android.gms.internal.ads.zzbun
    public final void zzo() {
        this.zza.zza();
    }

    @Override // com.google.android.gms.internal.ads.zzeqb, com.google.android.gms.internal.ads.zzbun
    public final void zzp(zzcbg zzcbgVar) {
        this.zza.zzb(zzcbgVar);
    }

    @Override // com.google.android.gms.internal.ads.zzeqb, com.google.android.gms.internal.ads.zzbun
    public final void zzr(zzcbk zzcbkVar) throws RemoteException {
        this.zza.zzb(new zzcbg(zzcbkVar.zze(), zzcbkVar.zzf()));
    }

    @Override // com.google.android.gms.internal.ads.zzeqb, com.google.android.gms.internal.ads.zzbun
    public final void zzt() throws RemoteException {
        this.zza.zzc();
    }

    @Override // com.google.android.gms.internal.ads.zzeqb, com.google.android.gms.internal.ads.zzbun
    public final void zzz() throws RemoteException {
        this.zza.zzb(null);
    }
}
