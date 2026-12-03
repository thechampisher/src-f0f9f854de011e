package com.google.android.gms.internal.ads;

import android.os.RemoteException;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzbgy {
    final /* synthetic */ zzbgz zza;
    private final byte[] zzb;
    private int zzc;

    /* synthetic */ zzbgy(zzbgz zzbgzVar, byte[] bArr, byte[] bArr2) {
        Objects.requireNonNull(zzbgzVar);
        this.zza = zzbgzVar;
        this.zzb = bArr;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: zzd, reason: merged with bridge method [inline-methods] */
    public final synchronized void zzc() {
        try {
            zzbgz zzbgzVar = this.zza;
            if (zzbgzVar.zzb) {
                zzbgzVar.zza.zzh(this.zzb);
                zzbgzVar.zza.zzi(0);
                zzbgzVar.zza.zzj(this.zzc);
                zzbgzVar.zza.zzg(null);
                zzbgzVar.zza.zzf();
                return;
            }
            return;
        } catch (RemoteException e) {
            com.google.android.gms.ads.internal.util.client.zzo.zze("Clearcut log failed", e);
            return;
        }
        throw th;
    }

    public final synchronized void zza() {
        this.zza.zza().execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzbgx
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zzc();
            }
        });
    }

    public final zzbgy zzb(int i) {
        this.zzc = i;
        return this;
    }
}
