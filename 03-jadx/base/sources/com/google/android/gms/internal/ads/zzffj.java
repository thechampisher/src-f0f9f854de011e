package com.google.android.gms.internal.ads;

import android.os.RemoteException;
import java.util.concurrent.atomic.AtomicReference;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzffj implements zzdbz, zzddv, zzfgy, com.google.android.gms.ads.internal.overlay.zzr, zzden, zzdcm, zzdkd {
    private final zzflo zza;
    private final AtomicReference zzb = new AtomicReference();
    private final AtomicReference zzc = new AtomicReference();
    private final AtomicReference zzd = new AtomicReference();
    private final AtomicReference zze = new AtomicReference();
    private final AtomicReference zzf = new AtomicReference();
    private final AtomicReference zzg = new AtomicReference();
    private final AtomicReference zzh = new AtomicReference();
    private zzffj zzi = null;

    public zzffj(zzflo zzfloVar) {
        this.zza = zzfloVar;
    }

    public static zzffj zzn(zzffj zzffjVar) {
        zzffj zzffjVar2 = new zzffj(zzffjVar.zza);
        zzffjVar2.zzi = zzffjVar;
        return zzffjVar2;
    }

    @Override // com.google.android.gms.internal.ads.zzdkd
    public final void zzdR() {
    }

    @Override // com.google.android.gms.ads.internal.overlay.zzr
    public final void zzdT() {
        zzffj zzffjVar = this.zzi;
        if (zzffjVar != null) {
            zzffjVar.zzdT();
        } else {
            zzfgq.zza(this.zzf, zzfeu.zza);
        }
    }

    @Override // com.google.android.gms.ads.internal.overlay.zzr
    public final void zzdU(final int i) {
        zzffj zzffjVar = this.zzi;
        if (zzffjVar != null) {
            zzffjVar.zzdU(i);
        } else {
            zzfgq.zza(this.zzf, new zzfgp() { // from class: com.google.android.gms.internal.ads.zzffa
                @Override // com.google.android.gms.internal.ads.zzfgp
                public final /* synthetic */ void zza(Object obj) {
                    ((com.google.android.gms.ads.internal.overlay.zzr) obj).zzdU(i);
                }
            });
        }
    }

    @Override // com.google.android.gms.ads.internal.overlay.zzr
    public final void zzdo() {
    }

    @Override // com.google.android.gms.ads.internal.overlay.zzr
    public final void zzdp() {
    }

    @Override // com.google.android.gms.ads.internal.overlay.zzr
    public final void zzdq() {
    }

    @Override // com.google.android.gms.internal.ads.zzdkd
    public final void zzdu() {
        zzffj zzffjVar = this.zzi;
        if (zzffjVar != null) {
            zzffjVar.zzdu();
        } else {
            zzfgq.zza(this.zzd, zzffg.zza);
        }
    }

    @Override // com.google.android.gms.ads.internal.overlay.zzr
    public final void zzdv() {
        zzffj zzffjVar = this.zzi;
        if (zzffjVar != null) {
            zzffjVar.zzdv();
        } else {
            zzfgq.zza(this.zzf, zzfev.zza);
        }
    }

    @Override // com.google.android.gms.ads.internal.overlay.zzr
    public final void zzdw() {
    }

    @Override // com.google.android.gms.ads.internal.overlay.zzr
    public final void zzdx() {
    }

    @Override // com.google.android.gms.ads.internal.overlay.zzr
    public final void zzdy() {
    }

    @Override // com.google.android.gms.ads.internal.overlay.zzr
    public final void zzdz() {
    }

    @Override // com.google.android.gms.ads.internal.overlay.zzr
    public final void zzh() {
        zzffj zzffjVar = this.zzi;
        if (zzffjVar != null) {
            zzffjVar.zzh();
            return;
        }
        zzfgq.zza(this.zzf, zzfew.zza);
        AtomicReference atomicReference = this.zzd;
        zzfgq.zza(atomicReference, zzffe.zza);
        zzfgq.zza(atomicReference, zzfff.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzdcm
    public final void zzj(final com.google.android.gms.ads.internal.client.zze zzeVar) {
        zzffj zzffjVar = this.zzi;
        if (zzffjVar != null) {
            zzffjVar.zzj(zzeVar);
        } else {
            zzfgq.zza(this.zzd, new zzfgp() { // from class: com.google.android.gms.internal.ads.zzffb
                @Override // com.google.android.gms.internal.ads.zzfgp
                public final /* synthetic */ void zza(Object obj) throws RemoteException {
                    ((zzbfv) obj).zze(zzeVar);
                }
            });
        }
    }

    @Override // com.google.android.gms.internal.ads.zzddv
    public final void zzl() {
        zzffj zzffjVar = this.zzi;
        if (zzffjVar != null) {
            zzffjVar.zzl();
        } else {
            zzfgq.zza(this.zze, zzfet.zza);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzden
    public final void zzm(final com.google.android.gms.ads.internal.client.zzt zztVar) {
        zzffj zzffjVar = this.zzi;
        if (zzffjVar != null) {
            zzffjVar.zzm(zztVar);
        } else {
            zzfgq.zza(this.zzg, new zzfgp() { // from class: com.google.android.gms.internal.ads.zzffc
                @Override // com.google.android.gms.internal.ads.zzfgp
                public final /* synthetic */ void zza(Object obj) throws RemoteException {
                    ((com.google.android.gms.ads.internal.client.zzdq) obj).zze(zztVar);
                }
            });
        }
    }

    public final void zzo(zzbfr zzbfrVar) {
        this.zzb.set(zzbfrVar);
    }

    public final void zzp(zzbfv zzbfvVar) {
        this.zzd.set(zzbfvVar);
    }

    public final void zzq(com.google.android.gms.ads.internal.overlay.zzr zzrVar) {
        this.zzf.set(zzrVar);
    }

    public final void zzr(com.google.android.gms.ads.internal.client.zzdq zzdqVar) {
        this.zzg.set(zzdqVar);
    }

    public final void zzs(zzfsb zzfsbVar) {
        this.zzh.set(zzfsbVar);
    }

    public final void zzu() {
        zzffj zzffjVar = this.zzi;
        if (zzffjVar != null) {
            zzffjVar.zzu();
            return;
        }
        this.zza.zzb();
        zzfgq.zza(this.zzc, zzffd.zza);
        zzfgq.zza(this.zzd, zzffh.zza);
        zzfgq.zza(this.zzh, zzffi.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzfgy
    public final void zzv(zzfgy zzfgyVar) {
        this.zzi = (zzffj) zzfgyVar;
    }

    public final void zzt(final zzbfo zzbfoVar) {
        zzffj zzffjVar = this.zzi;
        if (zzffjVar != null) {
            zzffjVar.zzt(zzbfoVar);
        } else {
            zzfgq.zza(this.zzb, new zzfgp() { // from class: com.google.android.gms.internal.ads.zzfex
                @Override // com.google.android.gms.internal.ads.zzfgp
                public final /* synthetic */ void zza(Object obj) throws RemoteException {
                    ((zzbfr) obj).zzb(zzbfoVar);
                }
            });
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdbz
    public final void zzdJ(final com.google.android.gms.ads.internal.client.zze zzeVar) {
        zzffj zzffjVar = this.zzi;
        if (zzffjVar != null) {
            zzffjVar.zzdJ(zzeVar);
            return;
        }
        AtomicReference atomicReference = this.zzb;
        zzfgq.zza(atomicReference, new zzfgp() { // from class: com.google.android.gms.internal.ads.zzfey
            @Override // com.google.android.gms.internal.ads.zzfgp
            public final /* synthetic */ void zza(Object obj) throws RemoteException {
                ((zzbfr) obj).zzd(zzeVar);
            }
        });
        zzfgq.zza(atomicReference, new zzfgp() { // from class: com.google.android.gms.internal.ads.zzfez
            @Override // com.google.android.gms.internal.ads.zzfgp
            public final /* synthetic */ void zza(Object obj) throws RemoteException {
                ((zzbfr) obj).zzc(zzeVar.zza);
            }
        });
    }
}
