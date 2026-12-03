package com.google.android.gms.internal.ads;

import android.os.RemoteException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzesu {
    private final zzdpi zza;
    private final zzesh zzb;
    private final zzdbz zzc;

    public zzesu(zzdpi zzdpiVar, zzdyq zzdyqVar) {
        this.zza = zzdpiVar;
        final zzesh zzeshVar = new zzesh(zzdyqVar);
        this.zzb = zzeshVar;
        final zzbrp zzbrpVarZze = zzdpiVar.zze();
        this.zzc = new zzdbz() { // from class: com.google.android.gms.internal.ads.zzest
            @Override // com.google.android.gms.internal.ads.zzdbz
            public final /* synthetic */ void zzdJ(com.google.android.gms.ads.internal.client.zze zzeVar) {
                zzeshVar.zzdJ(zzeVar);
                zzbrp zzbrpVar = zzbrpVarZze;
                if (zzbrpVar != null) {
                    try {
                        zzbrpVar.zzg(zzeVar);
                    } catch (RemoteException e) {
                        com.google.android.gms.ads.internal.util.client.zzo.zzl("#007 Could not call remote method.", e);
                    }
                }
                if (zzbrpVar != null) {
                    try {
                        zzbrpVar.zzf(zzeVar.zza);
                    } catch (RemoteException e2) {
                        com.google.android.gms.ads.internal.util.client.zzo.zzl("#007 Could not call remote method.", e2);
                    }
                }
            }
        };
    }

    public final void zza(com.google.android.gms.ads.internal.client.zzbh zzbhVar) {
        this.zzb.zzl(zzbhVar);
    }

    public final zzdnc zzb() {
        return new zzdnc(this.zza, this.zzb.zzi());
    }

    public final zzesh zzc() {
        return this.zzb;
    }

    public final zzddk zzd() {
        return this.zzb;
    }

    public final zzdbz zze() {
        return this.zzc;
    }
}
