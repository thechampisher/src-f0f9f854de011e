package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;
import java.util.ArrayDeque;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfmo {
    private final zzfls zza;
    private final zzfml zzb;
    private final zzflo zzc;
    private zzfmu zze;
    private int zzf = 1;
    private final ArrayDeque zzd = new ArrayDeque();

    public zzfmo(zzfls zzflsVar, zzflo zzfloVar, zzfml zzfmlVar) {
        this.zza = zzflsVar;
        this.zzc = zzfloVar;
        this.zzb = zzfmlVar;
        zzfloVar.zza(new zzfln() { // from class: com.google.android.gms.internal.ads.zzfmn
            @Override // com.google.android.gms.internal.ads.zzfln
            public final /* synthetic */ void zza() {
                this.zza.zzc();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: zzh, reason: merged with bridge method [inline-methods] */
    public final synchronized void zzd() {
        zzfmm zzfmmVar;
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzhk)).booleanValue() && !com.google.android.gms.ads.internal.zzt.zzh().zzo().zzi().zzi()) {
            this.zzd.clear();
            return;
        }
        if (zzi()) {
            while (true) {
                ArrayDeque arrayDeque = this.zzd;
                if (!arrayDeque.isEmpty()) {
                    zzfmmVar = (zzfmm) arrayDeque.pollFirst();
                    if (zzfmmVar == null || (zzfmmVar.zzb() != null && this.zza.zzc(zzfmmVar.zzb()))) {
                        break;
                    }
                }
            }
            zzfmu zzfmuVar = new zzfmu(this.zza, this.zzb, zzfmmVar);
            this.zze = zzfmuVar;
            zzfmuVar.zza(new zzfmj(this, zzfmmVar));
        }
    }

    private final synchronized boolean zzi() {
        return this.zze == null;
    }

    public final synchronized void zza(zzfmm zzfmmVar) {
        this.zzd.add(zzfmmVar);
    }

    public final synchronized ListenableFuture zzb(zzfmm zzfmmVar) {
        this.zzf = 2;
        if (zzi()) {
            return null;
        }
        return this.zze.zzb(zzfmmVar);
    }

    final /* synthetic */ void zzc() {
        synchronized (this) {
            this.zzf = 1;
            zzd();
        }
    }

    final /* synthetic */ ArrayDeque zze() {
        return this.zzd;
    }

    final /* synthetic */ void zzf(zzfmu zzfmuVar) {
        this.zze = null;
    }

    final /* synthetic */ int zzg() {
        return this.zzf;
    }
}
