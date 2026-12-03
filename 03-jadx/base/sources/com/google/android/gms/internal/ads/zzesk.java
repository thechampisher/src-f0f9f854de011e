package com.google.android.gms.internal.ads;

import android.os.RemoteException;
import java.util.concurrent.atomic.AtomicReference;
import javax.annotation.ParametersAreNonnullByDefault;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
@ParametersAreNonnullByDefault
public final class zzesk implements zzden {
    private final AtomicReference zza = new AtomicReference();

    public final void zza(com.google.android.gms.ads.internal.client.zzdq zzdqVar) {
        this.zza.set(zzdqVar);
    }

    @Override // com.google.android.gms.internal.ads.zzden
    public final void zzm(final com.google.android.gms.ads.internal.client.zzt zztVar) {
        zzfgq.zza(this.zza, new zzfgp() { // from class: com.google.android.gms.internal.ads.zzesj
            @Override // com.google.android.gms.internal.ads.zzfgp
            public final /* synthetic */ void zza(Object obj) throws RemoteException {
                ((com.google.android.gms.ads.internal.client.zzdq) obj).zze(zztVar);
            }
        });
    }
}
