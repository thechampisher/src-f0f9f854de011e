package com.google.android.gms.internal.ads;

import android.content.Context;
import android.os.RemoteException;
import android.view.View;
import android.view.ViewGroup;
import com.google.android.gms.dynamic.ObjectWrapper;
import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzcut extends zzcuq {
    private final Context zzc;
    private final View zzd;
    private final zzcjz zze;
    private final zzfjl zzf;
    private final zzcww zzg;
    private final zzdpi zzh;
    private final zzdkf zzi;
    private final zzilo zzj;
    private final Executor zzk;
    private com.google.android.gms.ads.internal.client.zzr zzl;

    zzcut(zzcwx zzcwxVar, Context context, zzfjl zzfjlVar, View view, zzcjz zzcjzVar, zzcww zzcwwVar, zzdpi zzdpiVar, zzdkf zzdkfVar, zzilo zziloVar, Executor executor) {
        super(zzcwxVar);
        this.zzc = context;
        this.zzd = view;
        this.zze = zzcjzVar;
        this.zzf = zzfjlVar;
        this.zzg = zzcwwVar;
        this.zzh = zzdpiVar;
        this.zzi = zzdkfVar;
        this.zzj = zziloVar;
        this.zzk = executor;
    }

    @Override // com.google.android.gms.internal.ads.zzcuq
    public final View zza() {
        return this.zzd;
    }

    @Override // com.google.android.gms.internal.ads.zzcuq
    public final void zzb(ViewGroup viewGroup, com.google.android.gms.ads.internal.client.zzr zzrVar) {
        zzcjz zzcjzVar;
        if (viewGroup == null || (zzcjzVar = this.zze) == null) {
            return;
        }
        zzcjzVar.zzaf(zzcmj.zza(zzrVar));
        viewGroup.setMinimumHeight(zzrVar.zzc);
        viewGroup.setMinimumWidth(zzrVar.zzf);
        this.zzl = zzrVar;
    }

    @Override // com.google.android.gms.internal.ads.zzcuq
    public final com.google.android.gms.ads.internal.client.zzea zzc() {
        try {
            return this.zzg.zza();
        } catch (zzfkk unused) {
            return null;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzcuq
    public final zzfjl zze() {
        com.google.android.gms.ads.internal.client.zzr zzrVar = this.zzl;
        if (zzrVar != null) {
            return zzfkj.zzb(zzrVar);
        }
        zzfjk zzfjkVar = this.zzb;
        if (zzfjkVar.zzac) {
            for (String str : zzfjkVar.zza) {
                if (str == null || !str.contains("FirstParty")) {
                }
            }
            View view = this.zzd;
            return new zzfjl(view.getWidth(), view.getHeight(), false);
        }
        return (zzfjl) zzfjkVar.zzr.get(0);
    }

    @Override // com.google.android.gms.internal.ads.zzcuq
    public final zzfjl zzf() {
        return this.zzf;
    }

    @Override // com.google.android.gms.internal.ads.zzcuq
    public final int zzg() {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zziZ)).booleanValue() && this.zzb.zzag) {
            if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzja)).booleanValue()) {
                return 0;
            }
        }
        return this.zza.zzb.zzb.zzc;
    }

    @Override // com.google.android.gms.internal.ads.zzcuq
    public final int zzh() {
        return this.zza.zzb.zzb.zzd;
    }

    @Override // com.google.android.gms.internal.ads.zzcuq
    public final void zzi() {
        this.zzi.zza();
    }

    @Override // com.google.android.gms.internal.ads.zzcwy
    public final void zzj() {
        this.zzk.execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzcus
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zzk();
            }
        });
        super.zzj();
    }

    final /* synthetic */ void zzk() {
        zzbmr zzbmrVarZzd = this.zzh.zzd();
        if (zzbmrVarZzd == null) {
            return;
        }
        try {
            zzbmrVarZzd.zze((com.google.android.gms.ads.internal.client.zzbu) this.zzj.zzb(), ObjectWrapper.wrap(this.zzc));
        } catch (RemoteException e) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzg("RemoteException when notifyAdLoad is called", e);
        }
    }
}
