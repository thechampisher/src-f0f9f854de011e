package com.google.android.gms.internal.ads;

import android.os.RemoteException;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzeam extends zzcbt {
    final /* synthetic */ zzeao zza;

    zzeam(zzeao zzeaoVar) {
        Objects.requireNonNull(zzeaoVar);
        this.zza = zzeaoVar;
    }

    @Override // com.google.android.gms.internal.ads.zzcbu
    public final void zze() throws RemoteException {
        zzeao zzeaoVar = this.zza;
        zzeaoVar.zze().zzk(zzeaoVar.zzd());
    }

    @Override // com.google.android.gms.internal.ads.zzcbu
    public final void zzf(int i) throws RemoteException {
        zzeao zzeaoVar = this.zza;
        zzeaoVar.zze().zzl(zzeaoVar.zzd(), i);
    }

    @Override // com.google.android.gms.internal.ads.zzcbu
    public final void zzg(com.google.android.gms.ads.internal.client.zze zzeVar) throws RemoteException {
        zzeao zzeaoVar = this.zza;
        zzeaoVar.zze().zzl(zzeaoVar.zzd(), zzeVar.zza);
    }
}
