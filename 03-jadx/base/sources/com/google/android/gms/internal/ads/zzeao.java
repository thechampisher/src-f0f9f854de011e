package com.google.android.gms.internal.ads;

import android.content.Context;
import android.os.RemoteException;
import com.google.android.gms.dynamic.ObjectWrapper;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzeao implements zzdzz {
    private final long zza;
    private final zzead zzb;
    private final zzfjb zzc;

    zzeao(long j, Context context, zzead zzeadVar, zzcmo zzcmoVar, String str) {
        this.zza = j;
        this.zzb = zzeadVar;
        zzfjd zzfjdVarZzq = zzcmoVar.zzq();
        zzfjdVarZzq.zzc(context);
        zzfjdVarZzq.zzb(str);
        this.zzc = zzfjdVarZzq.zza().zzb();
    }

    @Override // com.google.android.gms.internal.ads.zzdzz
    public final void zza(com.google.android.gms.ads.internal.client.zzm zzmVar) {
        try {
            this.zzc.zzc(zzmVar, new zzeam(this));
        } catch (RemoteException e) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzl("#007 Could not call remote method.", e);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdzz
    public final void zzb() {
        try {
            zzfjb zzfjbVar = this.zzc;
            zzfjbVar.zze(new zzean(this));
            zzfjbVar.zzb(ObjectWrapper.wrap(null));
        } catch (RemoteException e) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzl("#007 Could not call remote method.", e);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdzz
    public final void zzc() {
    }

    final /* synthetic */ long zzd() {
        return this.zza;
    }

    final /* synthetic */ zzead zze() {
        return this.zzb;
    }
}
