package com.google.android.gms.internal.ads;

import android.content.Context;
import android.os.RemoteException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzerj extends com.google.android.gms.ads.internal.client.zzbm {
    private final zzess zza;

    public zzerj(Context context, zzcmo zzcmoVar, zzfkc zzfkcVar, zzdpi zzdpiVar, com.google.android.gms.ads.internal.client.zzbh zzbhVar) {
        zzesu zzesuVar = new zzesu(zzdpiVar, zzcmoVar.zzD());
        zzesuVar.zza(zzbhVar);
        this.zza = new zzess(new zzete(zzcmoVar, context, zzesuVar, zzfkcVar), zzfkcVar.zzh());
    }

    @Override // com.google.android.gms.ads.internal.client.zzbn
    public final void zze(com.google.android.gms.ads.internal.client.zzm zzmVar) throws RemoteException {
        this.zza.zzb(zzmVar, 1);
    }

    @Override // com.google.android.gms.ads.internal.client.zzbn
    public final synchronized String zzf() {
        return this.zza.zzc();
    }

    @Override // com.google.android.gms.ads.internal.client.zzbn
    public final synchronized boolean zzg() throws RemoteException {
        return this.zza.zza();
    }

    @Override // com.google.android.gms.ads.internal.client.zzbn
    public final synchronized String zzh() {
        return this.zza.zzd();
    }

    @Override // com.google.android.gms.ads.internal.client.zzbn
    public final synchronized void zzi(com.google.android.gms.ads.internal.client.zzm zzmVar, int i) throws RemoteException {
        this.zza.zzb(zzmVar, i);
    }
}
