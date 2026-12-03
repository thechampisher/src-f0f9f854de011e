package com.google.android.gms.internal.ads;

import android.os.RemoteException;
import android.util.Pair;
import com.google.android.gms.ads.admanager.AppEventListener;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.BlockingQueue;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicReference;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzesh implements AppEventListener, zzdfc, zzddk, zzdbz, zzdcq, com.google.android.gms.ads.internal.client.zza, zzdbw, zzden, zzdcm, zzdkd {
    final zzdyq zza;
    private final AtomicReference zzc = new AtomicReference();
    private final AtomicReference zzd = new AtomicReference();
    private final AtomicReference zze = new AtomicReference();
    private final AtomicReference zzf = new AtomicReference();
    private final AtomicReference zzg = new AtomicReference();
    private final AtomicBoolean zzh = new AtomicBoolean(true);
    private final AtomicBoolean zzi = new AtomicBoolean(false);
    private final AtomicBoolean zzj = new AtomicBoolean(false);
    private final AtomicReference zzk = new AtomicReference();
    final BlockingQueue zzb = new ArrayBlockingQueue(((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzkj)).intValue());

    public zzesh(zzdyq zzdyqVar) {
        this.zza = zzdyqVar;
    }

    private final void zzs() {
        if (this.zzi.get() && this.zzj.get()) {
            BlockingQueue<Pair> blockingQueue = this.zzb;
            for (final Pair pair : blockingQueue) {
                zzfgq.zza(this.zzd, new zzfgp() { // from class: com.google.android.gms.internal.ads.zzerr
                    @Override // com.google.android.gms.internal.ads.zzfgp
                    public final /* synthetic */ void zza(Object obj) throws RemoteException {
                        Pair pair2 = pair;
                        ((com.google.android.gms.ads.internal.client.zzcl) obj).zzb((String) pair2.first, (String) pair2.second);
                    }
                });
            }
            blockingQueue.clear();
            this.zzh.set(false);
        }
    }

    @Override // com.google.android.gms.ads.internal.client.zza
    public final void onAdClicked() {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzmf)).booleanValue()) {
            return;
        }
        zzfgq.zza(this.zzc, zzerw.zza);
    }

    @Override // com.google.android.gms.ads.admanager.AppEventListener
    public final synchronized void onAppEvent(final String str, final String str2) {
        if (!this.zzh.get()) {
            zzfgq.zza(this.zzd, new zzfgp() { // from class: com.google.android.gms.internal.ads.zzerp
                @Override // com.google.android.gms.internal.ads.zzfgp
                public final /* synthetic */ void zza(Object obj) throws RemoteException {
                    ((com.google.android.gms.ads.internal.client.zzcl) obj).zzb(str, str2);
                }
            });
            return;
        }
        if (!this.zzb.offer(new Pair(str, str2))) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzd("The queue for app events is full, dropping the new event.");
            zzdyq zzdyqVar = this.zza;
            if (zzdyqVar != null) {
                zzdyp zzdypVarZza = zzdyqVar.zza();
                zzdypVarZza.zzc("action", "dae_action");
                zzdypVarZza.zzc("dae_name", str);
                zzdypVarZza.zzc("dae_data", str2);
                zzdypVarZza.zzd();
            }
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdbw
    public final void zzd(zzcau zzcauVar, String str, String str2) {
    }

    @Override // com.google.android.gms.internal.ads.zzdbz
    public final void zzdJ(final com.google.android.gms.ads.internal.client.zze zzeVar) {
        zzfgp zzfgpVar = new zzfgp() { // from class: com.google.android.gms.internal.ads.zzers
            @Override // com.google.android.gms.internal.ads.zzfgp
            public final /* synthetic */ void zza(Object obj) throws RemoteException {
                ((com.google.android.gms.ads.internal.client.zzbh) obj).zzd(zzeVar);
            }
        };
        AtomicReference atomicReference = this.zzc;
        zzfgq.zza(atomicReference, zzfgpVar);
        zzfgq.zza(atomicReference, new zzfgp() { // from class: com.google.android.gms.internal.ads.zzerm
            @Override // com.google.android.gms.internal.ads.zzfgp
            public final /* synthetic */ void zza(Object obj) throws RemoteException {
                ((com.google.android.gms.ads.internal.client.zzbh) obj).zzc(zzeVar.zza);
            }
        });
        zzfgq.zza(this.zzf, new zzfgp() { // from class: com.google.android.gms.internal.ads.zzern
            @Override // com.google.android.gms.internal.ads.zzfgp
            public final /* synthetic */ void zza(Object obj) throws RemoteException {
                ((com.google.android.gms.ads.internal.client.zzbk) obj).zzc(zzeVar);
            }
        });
        this.zzh.set(false);
        this.zzb.clear();
    }

    @Override // com.google.android.gms.internal.ads.zzdbw
    public final void zzdK() {
        zzfgq.zza(this.zzc, zzert.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzdfc
    public final void zzdP(zzcai zzcaiVar) {
    }

    @Override // com.google.android.gms.internal.ads.zzdfc
    public final void zzdQ(zzfjv zzfjvVar) {
        this.zzh.set(true);
        this.zzj.set(false);
    }

    @Override // com.google.android.gms.internal.ads.zzdkd
    public final void zzdR() {
        zzfgq.zza(this.zzc, zzerx.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzdcq
    public final void zzdr() {
        zzfgq.zza(this.zzc, zzerz.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzdbw
    public final void zzds() {
        zzfgq.zza(this.zzc, zzesa.zza);
        zzfgq.zza(this.zzg, zzesf.zza);
        zzfgq.zza(this.zzk, zzesg.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzdbw
    public final void zzdt() {
        zzfgq.zza(this.zzc, zzerv.zza);
        AtomicReference atomicReference = this.zzg;
        zzfgq.zza(atomicReference, zzesc.zza);
        zzfgq.zza(atomicReference, zzesd.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzdkd
    public final void zzdu() {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzmf)).booleanValue()) {
            zzfgq.zza(this.zzc, zzery.zza);
        }
        zzfgq.zza(this.zzg, zzese.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzdbw
    public final void zze() {
    }

    @Override // com.google.android.gms.internal.ads.zzdbw
    public final void zzf() {
    }

    @Override // com.google.android.gms.internal.ads.zzddk
    public final synchronized void zzg() {
        zzfgq.zza(this.zzc, zzeru.zza);
        zzfgq.zza(this.zzf, zzesb.zza);
        this.zzj.set(true);
        zzs();
    }

    public final synchronized com.google.android.gms.ads.internal.client.zzbh zzi() {
        return (com.google.android.gms.ads.internal.client.zzbh) this.zzc.get();
    }

    @Override // com.google.android.gms.internal.ads.zzdcm
    public final void zzj(final com.google.android.gms.ads.internal.client.zze zzeVar) {
        zzfgq.zza(this.zzg, new zzfgp() { // from class: com.google.android.gms.internal.ads.zzerq
            @Override // com.google.android.gms.internal.ads.zzfgp
            public final /* synthetic */ void zza(Object obj) throws RemoteException {
                ((com.google.android.gms.ads.internal.client.zzcs) obj).zzb(zzeVar);
            }
        });
    }

    public final synchronized com.google.android.gms.ads.internal.client.zzcl zzk() {
        return (com.google.android.gms.ads.internal.client.zzcl) this.zzd.get();
    }

    public final void zzl(com.google.android.gms.ads.internal.client.zzbh zzbhVar) {
        this.zzc.set(zzbhVar);
    }

    @Override // com.google.android.gms.internal.ads.zzden
    public final void zzm(final com.google.android.gms.ads.internal.client.zzt zztVar) {
        zzfgq.zza(this.zze, new zzfgp() { // from class: com.google.android.gms.internal.ads.zzero
            @Override // com.google.android.gms.internal.ads.zzfgp
            public final /* synthetic */ void zza(Object obj) throws RemoteException {
                ((com.google.android.gms.ads.internal.client.zzdq) obj).zze(zztVar);
            }
        });
    }

    public final void zzn(zzfsb zzfsbVar) {
        this.zzk.set(zzfsbVar);
    }

    public final void zzo(com.google.android.gms.ads.internal.client.zzcl zzclVar) {
        this.zzd.set(zzclVar);
        this.zzi.set(true);
        zzs();
    }

    public final void zzp(com.google.android.gms.ads.internal.client.zzdq zzdqVar) {
        this.zze.set(zzdqVar);
    }

    public final void zzq(com.google.android.gms.ads.internal.client.zzbk zzbkVar) {
        this.zzf.set(zzbkVar);
    }

    public final void zzr(com.google.android.gms.ads.internal.client.zzcs zzcsVar) {
        this.zzg.set(zzcsVar);
    }
}
