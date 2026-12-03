package com.google.android.gms.internal.ads;

import android.app.Activity;
import android.content.Context;
import android.os.Bundle;
import android.os.RemoteException;
import androidx.exifinterface.media.ExifInterface;
import com.google.android.gms.ads.AdFormat;
import com.google.android.gms.ads.internal.ClientApi;
import com.google.android.gms.common.internal.Preconditions;
import com.google.android.gms.common.util.Clock;
import com.google.common.util.concurrent.ListenableFuture;
import com.google.firebase.remoteconfig.FirebaseRemoteConfig;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.PriorityQueue;
import java.util.Queue;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public abstract class zzftc {
    protected final ClientApi zza;
    protected final Context zzb;
    protected final int zzc;
    protected final zzfkz zzd;
    protected com.google.android.gms.ads.internal.client.zzfp zze;
    protected final zzfrq zzf;
    protected AtomicBoolean zzg;
    protected com.google.android.gms.ads.internal.client.zzce zzh;
    protected final ScheduledExecutorService zzi;
    private com.google.android.gms.ads.internal.client.zzcb zzj;
    private final Queue zzk;
    private final zzfrz zzl;
    private final String zzm;
    private AtomicBoolean zzn;
    private final zzfnt zzo;
    private AtomicBoolean zzp;
    private AtomicBoolean zzq;
    private zzfsg zzr;
    private final Clock zzs;
    private final zzfsn zzt;

    public zzftc(ClientApi clientApi, Context context, int i, zzfkz zzfkzVar, com.google.android.gms.ads.internal.client.zzfp zzfpVar, com.google.android.gms.ads.internal.client.zzcb zzcbVar, ScheduledExecutorService scheduledExecutorService, zzfnt zzfntVar, zzfrz zzfrzVar, Clock clock) {
        this("none", clientApi, context, i, zzfkzVar, zzfpVar, scheduledExecutorService, zzfntVar, zzfrzVar, clock, null);
        this.zzj = zzcbVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: zzN, reason: merged with bridge method [inline-methods] */
    public final synchronized void zzC(Object obj) {
        this.zzn.set(false);
        if (obj != null) {
            this.zzl.zza();
            this.zzq.set(true);
            zzQ(obj);
        }
        if (obj == null || this.zzf == null) {
            zzR(obj == null);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: zzO, reason: merged with bridge method [inline-methods] */
    public final synchronized void zzD(Throwable th) {
        this.zzn.set(false);
        if ((th instanceof zzfrr) && ((zzfrr) th).zza() == 0) {
            throw null;
        }
        zzR(true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: zzP, reason: merged with bridge method [inline-methods] */
    public final synchronized void zzE(com.google.android.gms.ads.internal.client.zze zzeVar) {
        if (this.zzp.get()) {
            com.google.android.gms.ads.internal.util.zzs.zza.post(new zzfsv(this, zzeVar));
        }
        this.zzn.set(false);
        int i = zzeVar.zza;
        if (i != 1 && i != 8 && i != 10 && i != 11) {
            zzR(true);
            return;
        }
        com.google.android.gms.ads.internal.client.zzfp zzfpVar = this.zze;
        int i2 = zzfpVar.zzb;
        String str = zzfpVar.zza;
        StringBuilder sb = new StringBuilder(String.valueOf(i2).length() + 26 + String.valueOf(str).length() + 61);
        sb.append("Preloading ");
        sb.append(i2);
        sb.append(", for adUnitId:");
        sb.append(str);
        sb.append(", Ad load failed. Stop preloading due to non-retriable error:");
        String string = sb.toString();
        int i3 = com.google.android.gms.ads.internal.util.zze.zza;
        com.google.android.gms.ads.internal.util.client.zzo.zzh(string);
        this.zzg.set(false);
        zzfrq zzfrqVar = this.zzf;
        if (zzfrqVar != null) {
            zzfrqVar.zza(this);
        }
        zzfsm zzfsmVar = new zzfsm(this.zze.zza, zzo());
        zzfsmVar.zza(this.zzm);
        this.zzr.zzk(this.zzs.currentTimeMillis(), new zzfsn(zzfsmVar, null), zzeVar, this.zze.zzd, zzp(), zzI());
    }

    private final synchronized void zzQ(Object obj) {
        com.google.android.gms.ads.internal.client.zzdx zzdxVarZzc = zzc(obj);
        double dZzl = !(zzdxVarZzc instanceof zzdbp) ? FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE : ((zzdbp) zzdxVarZzc).zzl();
        com.google.android.gms.ads.internal.client.zzdx zzdxVarZzc2 = zzc(obj);
        int iZzm = zzdxVarZzc2 instanceof zzdbp ? ((zzdbp) zzdxVarZzc2).zzm() : 2;
        Clock clock = this.zzs;
        zzfsp zzfspVar = new zzfsp(obj, clock, dZzl, iZzm);
        this.zzk.add(zzfspVar);
        com.google.android.gms.ads.internal.client.zzdx zzdxVarZzc3 = zzc(obj);
        long jCurrentTimeMillis = clock.currentTimeMillis();
        if (this.zzp.get()) {
            com.google.android.gms.ads.internal.util.zzs.zza.post(new zzfst(this, zzdxVarZzc3));
        }
        ScheduledExecutorService scheduledExecutorService = this.zzi;
        scheduledExecutorService.execute(new zzfsu(this, jCurrentTimeMillis, zzdxVarZzc3));
        if (this.zzf != null) {
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzE)).booleanValue()) {
                this.zzo.zzb(new Runnable() { // from class: com.google.android.gms.internal.ads.zzfta
                    @Override // java.lang.Runnable
                    public final /* synthetic */ void run() {
                        this.zza.zzB();
                    }
                }, zzfspVar.zzc(), TimeUnit.MILLISECONDS);
                return;
            } else {
                scheduledExecutorService.schedule(new Runnable() { // from class: com.google.android.gms.internal.ads.zzfsz
                    @Override // java.lang.Runnable
                    public final /* synthetic */ void run() {
                        this.zza.zzA();
                    }
                }, zzfspVar.zzc(), TimeUnit.MILLISECONDS);
                return;
            }
        }
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzE)).booleanValue()) {
            this.zzo.zzb(new zzfss(this), zzfspVar.zzc(), TimeUnit.MILLISECONDS);
        } else {
            scheduledExecutorService.schedule(new zzfss(this), zzfspVar.zzc(), TimeUnit.MILLISECONDS);
        }
    }

    private final synchronized void zzR(boolean z) {
        zzfrq zzfrqVar = this.zzf;
        if (zzfrqVar != null) {
            if (z) {
                this.zzl.zzc();
            }
            zzfrqVar.zza(this);
        } else {
            zzfrz zzfrzVar = this.zzl;
            if (zzfrzVar.zze()) {
                return;
            }
            if (z) {
                zzfrzVar.zzc();
            }
            this.zzi.schedule(new zzfss(this), zzfrzVar.zzb(), TimeUnit.MILLISECONDS);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: zzS, reason: merged with bridge method [inline-methods] and merged with bridge method [inline-methods] */
    public final synchronized void zzB() {
        Iterator it = this.zzk.iterator();
        while (it.hasNext()) {
            if (((zzfsp) it.next()).zzb()) {
                it.remove();
                zzfrq zzfrqVar = this.zzf;
                if (zzfrqVar != null) {
                    zzfrqVar.zza(this);
                } else {
                    continue;
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: zzT, reason: merged with bridge method [inline-methods] */
    public final synchronized void zzF(com.google.android.gms.ads.internal.client.zze zzeVar) {
        com.google.android.gms.ads.internal.client.zzce zzceVar = this.zzh;
        if (zzceVar != null) {
            try {
                zzceVar.zzg(this.zzm, zzeVar);
            } catch (RemoteException unused) {
                int i = com.google.android.gms.ads.internal.util.zze.zza;
                com.google.android.gms.ads.internal.util.client.zzo.zzi("Failed to call onAdFailedToPreload");
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:16:0x0026 A[DONT_GENERATE] */
    /* JADX WARN: Code duplicated, block: B:21:0x0016 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Instruction removed from duplicated block: B:16:0x0026, please report this as an issue */
    /* JADX INFO: renamed from: zzU, reason: merged with bridge method [inline-methods] */
    public final synchronized void zzG(com.google.android.gms.ads.internal.client.zzdx zzdxVar) {
        com.google.android.gms.ads.internal.client.zzce zzceVar;
        com.google.android.gms.ads.internal.client.zzcb zzcbVar = this.zzj;
        if (zzcbVar == null) {
            zzceVar = this.zzh;
            if (zzceVar != null) {
                zzceVar.zze(this.zzm, zzdxVar);
                return;
            }
            return;
        }
        try {
            zzcbVar.zze(this.zze);
        } catch (RemoteException unused) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzi("Failed to call onAdsAvailable");
        }
        zzceVar = this.zzh;
        if (zzceVar != null) {
            try {
                zzceVar.zze(this.zzm, zzdxVar);
                return;
            } catch (RemoteException unused2) {
                int i2 = com.google.android.gms.ads.internal.util.zze.zza;
                com.google.android.gms.ads.internal.util.client.zzo.zzi("Failed to call onAdPreloaded");
                return;
            }
        }
        return;
        throw th;
    }

    private final synchronized void zzV() {
        if (this.zzq.get() && this.zzk.isEmpty()) {
            this.zzq.set(false);
            if (this.zzp.get()) {
                com.google.android.gms.ads.internal.util.zzs.zza.post(new zzfsw(this));
            }
            this.zzi.execute(new zzfsx(this));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:16:0x0026 A[DONT_GENERATE] */
    /* JADX WARN: Code duplicated, block: B:21:0x0016 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Instruction removed from duplicated block: B:16:0x0026, please report this as an issue */
    /* JADX INFO: renamed from: zzW, reason: merged with bridge method [inline-methods] */
    public final synchronized void zzH() {
        com.google.android.gms.ads.internal.client.zzce zzceVar;
        com.google.android.gms.ads.internal.client.zzcb zzcbVar = this.zzj;
        if (zzcbVar == null) {
            zzceVar = this.zzh;
            if (zzceVar != null) {
                zzceVar.zzf(this.zzm);
                return;
            }
            return;
        }
        try {
            zzcbVar.zzf(this.zze);
        } catch (RemoteException unused) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzi("Failed to call onAdsExhausted");
        }
        zzceVar = this.zzh;
        if (zzceVar != null) {
            try {
                zzceVar.zzf(this.zzm);
                return;
            } catch (RemoteException unused2) {
                int i2 = com.google.android.gms.ads.internal.util.zze.zza;
                com.google.android.gms.ads.internal.util.client.zzo.zzi("Failed to call onAdsExhausted");
                return;
            }
        }
        return;
        throw th;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: zzX, reason: merged with bridge method [inline-methods] */
    public final String zzI() {
        return true != "none".equals(this.zzm) ? ExifInterface.GPS_MEASUREMENT_2D : "1";
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String zzY(com.google.android.gms.ads.internal.client.zzdx zzdxVar) {
        if (zzdxVar instanceof zzdbp) {
            return ((zzdbp) zzdxVar).zzk();
        }
        return null;
    }

    final /* synthetic */ zzfsg zzJ() {
        return this.zzr;
    }

    final /* synthetic */ Clock zzK() {
        return this.zzs;
    }

    final /* synthetic */ zzfsn zzL() {
        return this.zzt;
    }

    protected abstract ListenableFuture zza(Context context);

    protected long zzb() {
        throw null;
    }

    protected abstract com.google.android.gms.ads.internal.client.zzdx zzc(Object obj);

    public final synchronized zzftc zzd() {
        this.zzi.submit(new zzfss(this));
        return this;
    }

    public final synchronized void zze() {
        if (!this.zzn.get() && this.zzg.get() && this.zzk.size() < this.zze.zzd) {
            this.zzn.set(true);
            this.zzi.submit(new Runnable() { // from class: com.google.android.gms.internal.ads.zzftb
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzw();
                }
            });
        }
    }

    public final synchronized boolean zzf() {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzJ)).booleanValue()) {
            this.zzl.zza();
        }
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzD)).booleanValue() && this.zzf == null) {
            zzv();
        } else {
            zzB();
        }
        return !this.zzk.isEmpty();
    }

    public final synchronized Object zzg() {
        boolean z = true;
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzM)).booleanValue()) {
            if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzK)).booleanValue() || this.zzk.size() == 1) {
                this.zzl.zza();
            }
        }
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzL)).booleanValue()) {
            zzB();
        }
        Queue queue = this.zzk;
        zzfsp zzfspVar = (zzfsp) queue.poll();
        AtomicBoolean atomicBoolean = this.zzq;
        if (zzfspVar == null) {
            z = false;
        }
        atomicBoolean.set(z);
        if (zzfspVar == null) {
            zzfspVar = null;
        } else if (!queue.isEmpty()) {
            zzfsp zzfspVar2 = (zzfsp) queue.peek();
            AdFormat adFormat = AdFormat.getAdFormat(this.zze.zzb);
            String strZzY = zzY(zzc(zzfspVar.zza()));
            if (zzfspVar2 != null && adFormat != null && strZzY != null && zzfspVar2.zzd() < zzfspVar.zzd()) {
                this.zzr.zzg(this.zzs.currentTimeMillis(), this.zze.zzd, zzp(), strZzY, this.zzt, zzI());
            }
        }
        zzfrq zzfrqVar = this.zzf;
        if (zzfrqVar != null) {
            zzfrqVar.zzb(this);
        } else {
            long jZzz = zzz();
            if (jZzz > 0) {
                this.zzi.schedule(new zzfss(this), jZzz, TimeUnit.MILLISECONDS);
            } else {
                zzv();
            }
        }
        if (zzfspVar == null) {
            return null;
        }
        return zzfspVar.zza();
    }

    public final void zzh() {
        this.zzg.set(false);
        this.zzp.set(false);
    }

    public final void zzi() {
        this.zzg.set(false);
    }

    public final synchronized void zzj() {
        this.zzg.set(true);
        this.zzp.set(true);
        if (this.zzf == null) {
            this.zzi.submit(new zzfss(this));
        }
    }

    public final synchronized String zzk() {
        Object objZzs;
        objZzs = zzs();
        return zzY(objZzs == null ? null : zzc(objZzs));
    }

    public final void zzl(zzfsg zzfsgVar) {
        this.zzr = zzfsgVar;
    }

    public final synchronized void zzm(int i) {
        Preconditions.checkArgument(i >= 5);
        this.zzl.zzf(i);
    }

    protected final String zzn() {
        return this.zzm;
    }

    protected final AdFormat zzo() {
        return AdFormat.getAdFormat(this.zze.zzb);
    }

    protected final synchronized int zzp() {
        return this.zzk.size();
    }

    protected final boolean zzq() {
        return this.zzg.get() && !this.zzn.get() && zzp() < this.zze.zzd && !this.zzl.zzd();
    }

    protected final synchronized void zzr() {
        this.zzk.clear();
    }

    protected final synchronized Object zzs() {
        zzfsp zzfspVar = (zzfsp) this.zzk.peek();
        if (zzfspVar == null) {
            return null;
        }
        return zzfspVar.zza();
    }

    protected final boolean zzt() {
        return this.zzn.get();
    }

    protected final int zzu() {
        int iZzp = zzp();
        int i = iZzp - 1;
        if (!this.zzn.get()) {
            iZzp = i;
        }
        return Math.max(iZzp, 0);
    }

    protected final synchronized void zzv() {
        zzB();
        zzV();
        if (!this.zzn.get() && this.zzg.get() && this.zzk.size() < this.zze.zzd) {
            this.zzn.set(true);
            zzw();
        }
    }

    protected final synchronized void zzw() {
        ListenableFuture listenableFutureZza;
        Activity activityZzd = com.google.android.gms.ads.internal.zzt.zzg().zzd();
        if (activityZzd == null) {
            String str = this.zze.zza;
            String.valueOf(str);
            String strValueOf = String.valueOf(str);
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzi("Empty activity context at preloading: ".concat(strValueOf));
            listenableFutureZza = zza(this.zzb);
        } else {
            listenableFutureZza = zza(activityZzd);
        }
        zzhav.zzr(listenableFutureZza, new zzfsq(this), this.zzi);
    }

    protected final void zzx(int i) {
        zzfrq zzfrqVar;
        Preconditions.checkArgument(i > 0);
        AdFormat adFormat = AdFormat.getAdFormat(this.zze.zzb);
        int i2 = this.zze.zzd;
        int size = this.zzk.size();
        synchronized (this) {
            this.zze = this.zze.zza(i);
            Queue queue = this.zzk;
            if (queue.size() > i) {
                if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzx)).booleanValue()) {
                    ArrayList arrayList = new ArrayList();
                    for (int i3 = 0; i3 < i; i3++) {
                        zzfsp zzfspVar = (zzfsp) queue.poll();
                        if (zzfspVar != null) {
                            arrayList.add(zzfspVar);
                        }
                    }
                    queue.clear();
                    queue.addAll(arrayList);
                    if (size > arrayList.size() && (zzfrqVar = this.zzf) != null) {
                        int size2 = size - arrayList.size();
                        if (arrayList.isEmpty()) {
                            size2--;
                        }
                        zzfrqVar.zzd(this, size2);
                    }
                }
            }
        }
        zzfsg zzfsgVar = this.zzr;
        if (zzfsgVar == null || adFormat == null) {
            return;
        }
        zzfsgVar.zzc(i2, i, this.zzs.currentTimeMillis(), new zzfsn(new zzfsm(this.zze.zza, adFormat), null));
    }

    protected final void zzy(com.google.android.gms.ads.internal.client.zzm zzmVar) {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzC)).booleanValue()) {
            Bundle bundle = zzmVar.zzB;
            bundle.putInt("plcs", zzp());
            bundle.putInt("plbs", this.zze.zzd);
            bundle.putString("plid", this.zzm);
        }
    }

    final long zzz() {
        long jZzb = zzb();
        if (jZzb >= 0) {
            return jZzb;
        }
        return ((Long) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzQ)).longValue();
    }

    public zzftc(String str, ClientApi clientApi, Context context, int i, zzfkz zzfkzVar, com.google.android.gms.ads.internal.client.zzfp zzfpVar, com.google.android.gms.ads.internal.client.zzce zzceVar, ScheduledExecutorService scheduledExecutorService, zzfnt zzfntVar, zzfrz zzfrzVar, Clock clock, zzfrq zzfrqVar) {
        this(str, clientApi, context, i, zzfkzVar, zzfpVar, scheduledExecutorService, zzfntVar, zzfrzVar, clock, zzfrqVar);
        this.zzh = zzceVar;
    }

    private zzftc(String str, ClientApi clientApi, Context context, int i, zzfkz zzfkzVar, com.google.android.gms.ads.internal.client.zzfp zzfpVar, ScheduledExecutorService scheduledExecutorService, zzfnt zzfntVar, zzfrz zzfrzVar, Clock clock, zzfrq zzfrqVar) {
        Queue priorityQueue;
        this.zzm = str;
        this.zza = clientApi;
        this.zzb = context;
        this.zzc = i;
        this.zzd = zzfkzVar;
        this.zze = zzfpVar;
        int iMax = Math.max(1, zzfpVar.zzd);
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzac)).booleanValue()) {
            priorityQueue = new zzftf();
        } else {
            priorityQueue = new PriorityQueue(iMax, zzfsy.zza);
        }
        this.zzk = priorityQueue;
        this.zzg = new AtomicBoolean(true);
        this.zzn = new AtomicBoolean(false);
        this.zzi = scheduledExecutorService;
        this.zzo = zzfntVar;
        this.zzl = zzfrzVar;
        this.zzp = new AtomicBoolean(true);
        this.zzq = new AtomicBoolean(false);
        this.zzs = clock;
        zzfsm zzfsmVar = new zzfsm(zzfpVar.zza, AdFormat.getAdFormat(this.zze.zzb));
        zzfsmVar.zza(str);
        this.zzt = new zzfsn(zzfsmVar, null);
        this.zzf = zzfrqVar;
    }
}
