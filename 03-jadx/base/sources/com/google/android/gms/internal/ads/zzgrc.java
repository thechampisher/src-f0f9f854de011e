package com.google.android.gms.internal.ads;

import android.content.ComponentName;
import android.content.ServiceConnection;
import android.os.IBinder;
import android.os.IInterface;
import android.os.RemoteException;
import java.util.Iterator;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgrc implements ServiceConnection {
    final /* synthetic */ zzgri zza;

    /* synthetic */ zzgrc(zzgri zzgriVar, byte[] bArr) {
        Objects.requireNonNull(zzgriVar);
        this.zza = zzgriVar;
    }

    @Override // android.content.ServiceConnection
    public final void onServiceConnected(ComponentName componentName, final IBinder iBinder) {
        zzgri zzgriVar = this.zza;
        zzgriVar.zzi().zza("LmdServiceConnectionManager.onServiceConnected(%s)", componentName);
        zzgriVar.zzh(new Runnable() { // from class: com.google.android.gms.internal.ads.zzgrb
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                zzgpm zzgpmVarZzb = zzgpl.zzb(iBinder);
                zzgrc zzgrcVar = this.zza;
                zzgri zzgriVar2 = zzgrcVar.zza;
                zzgriVar2.zzn(zzgpmVarZzb);
                zzgriVar2.zzi().zza("linkToDeath", new Object[0]);
                try {
                    IInterface iInterfaceZzm = zzgriVar2.zzm();
                    if (iInterfaceZzm == null) {
                        throw null;
                    }
                    IInterface iInterface = iInterfaceZzm;
                    iInterfaceZzm.asBinder().linkToDeath(zzgriVar2.zzl(), 0);
                    zzgri zzgriVar3 = zzgrcVar.zza;
                    zzgriVar3.zzk(false);
                    synchronized (zzgriVar3.zzj()) {
                        Iterator it = zzgriVar3.zzj().iterator();
                        while (it.hasNext()) {
                            ((Runnable) it.next()).run();
                        }
                        zzgriVar3.zzj().clear();
                    }
                } catch (RemoteException e) {
                    zzgrcVar.zza.zzi().zzd(e, "linkToDeath failed", new Object[0]);
                }
            }
        });
    }

    @Override // android.content.ServiceConnection
    public final void onServiceDisconnected(ComponentName componentName) {
        zzgri zzgriVar = this.zza;
        zzgriVar.zzi().zza("LmdServiceConnectionManager.onServiceDisconnected(%s)", componentName);
        zzgriVar.zzh(new Runnable() { // from class: com.google.android.gms.internal.ads.zzgra
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                zzgri zzgriVar2 = this.zza.zza;
                zzgriVar2.zzi().zza("unlinkToDeath", new Object[0]);
                IInterface iInterfaceZzm = zzgriVar2.zzm();
                iInterfaceZzm.getClass();
                iInterfaceZzm.asBinder().unlinkToDeath(zzgriVar2.zzl(), 0);
                zzgriVar2.zzn(null);
                zzgriVar2.zzk(false);
            }
        });
    }
}
