package com.google.android.gms.internal.ads;

import android.os.RemoteException;
import android.view.View;
import com.google.android.gms.dynamic.IObjectWrapper;
import com.google.android.gms.dynamic.ObjectWrapper;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzemf extends zzbvt {
    final /* synthetic */ zzemg zza;
    private final zzela zzb;

    /* synthetic */ zzemf(zzemg zzemgVar, zzela zzelaVar, byte[] bArr) {
        Objects.requireNonNull(zzemgVar);
        this.zza = zzemgVar;
        this.zzb = zzelaVar;
    }

    @Override // com.google.android.gms.internal.ads.zzbvu
    public final void zze(IObjectWrapper iObjectWrapper) throws RemoteException {
        this.zza.zzd((View) ObjectWrapper.unwrap(iObjectWrapper));
        ((zzemm) this.zzb.zzc).zzj();
    }

    @Override // com.google.android.gms.internal.ads.zzbvu
    public final void zzf(String str) throws RemoteException {
        ((zzemm) this.zzb.zzc).zzw(0, str);
    }

    @Override // com.google.android.gms.internal.ads.zzbvu
    public final void zzg(com.google.android.gms.ads.internal.client.zze zzeVar) throws RemoteException {
        ((zzemm) this.zzb.zzc).zzx(zzeVar);
    }

    @Override // com.google.android.gms.internal.ads.zzbvu
    public final void zzh(zzbuq zzbuqVar) throws RemoteException {
        this.zza.zze(zzbuqVar);
        ((zzemm) this.zzb.zzc).zzj();
    }
}
