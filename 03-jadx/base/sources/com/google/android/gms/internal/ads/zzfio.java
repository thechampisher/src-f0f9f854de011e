package com.google.android.gms.internal.ads;

import android.os.RemoteException;
import com.google.android.gms.ads.rewarded.OnAdMetadataChangedListener;
import java.util.concurrent.atomic.AtomicReference;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfio implements OnAdMetadataChangedListener, zzddk, zzdbz, zzdbw, zzdcm, zzden, zzfgy, zzdkd {
    private final zzflo zza;
    private final AtomicReference zzb = new AtomicReference();
    private final AtomicReference zzc = new AtomicReference();
    private final AtomicReference zzd = new AtomicReference();
    private final AtomicReference zze = new AtomicReference();
    private final AtomicReference zzf = new AtomicReference();
    private final AtomicReference zzg = new AtomicReference();
    private final AtomicReference zzh = new AtomicReference();
    private final AtomicReference zzi = new AtomicReference();
    private zzfio zzj = null;

    public zzfio(zzflo zzfloVar) {
        this.zza = zzfloVar;
    }

    @Override // com.google.android.gms.ads.rewarded.OnAdMetadataChangedListener
    public final void onAdMetadataChanged() {
        zzfio zzfioVar = this.zzj;
        if (zzfioVar != null) {
            zzfioVar.onAdMetadataChanged();
        } else {
            zzfgq.zza(this.zzb, zzfin.zza);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdkd
    public final void zzdR() {
    }

    @Override // com.google.android.gms.internal.ads.zzdbw
    public final void zzds() {
        zzfio zzfioVar = this.zzj;
        if (zzfioVar != null) {
            zzfioVar.zzds();
            return;
        }
        this.zza.zzb();
        zzfgq.zza(this.zzd, zzfic.zza);
        zzfgq.zza(this.zze, zzfih.zza);
        zzfgq.zza(this.zzi, zzfim.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzdkd
    public final void zzdu() {
        zzfio zzfioVar = this.zzj;
        if (zzfioVar != null) {
            zzfioVar.zzdu();
        } else {
            zzfgq.zza(this.zzd, zzfid.zza);
        }
    }

    public final void zzh(zzcbu zzcbuVar) {
        this.zzc.set(zzcbuVar);
    }

    public final void zzi(zzcbq zzcbqVar) {
        this.zzd.set(zzcbqVar);
    }

    @Override // com.google.android.gms.internal.ads.zzdcm
    public final void zzj(final com.google.android.gms.ads.internal.client.zze zzeVar) {
        zzfio zzfioVar = this.zzj;
        if (zzfioVar != null) {
            zzfioVar.zzj(zzeVar);
            return;
        }
        AtomicReference atomicReference = this.zzd;
        zzfgq.zza(atomicReference, new zzfgp() { // from class: com.google.android.gms.internal.ads.zzfhx
            @Override // com.google.android.gms.internal.ads.zzfgp
            public final /* synthetic */ void zza(Object obj) throws RemoteException {
                ((zzcbq) obj).zzi(zzeVar);
            }
        });
        zzfgq.zza(atomicReference, new zzfgp() { // from class: com.google.android.gms.internal.ads.zzfhy
            @Override // com.google.android.gms.internal.ads.zzfgp
            public final /* synthetic */ void zza(Object obj) throws RemoteException {
                ((zzcbq) obj).zzh(zzeVar.zza);
            }
        });
    }

    public final void zzk(OnAdMetadataChangedListener onAdMetadataChangedListener) {
        this.zzb.set(onAdMetadataChangedListener);
    }

    public final void zzl(com.google.android.gms.ads.internal.client.zzdq zzdqVar) {
        this.zzh.set(zzdqVar);
    }

    @Override // com.google.android.gms.internal.ads.zzden
    public final void zzm(final com.google.android.gms.ads.internal.client.zzt zztVar) {
        zzfio zzfioVar = this.zzj;
        if (zzfioVar != null) {
            zzfioVar.zzm(zztVar);
        } else {
            zzfgq.zza(this.zzh, new zzfgp() { // from class: com.google.android.gms.internal.ads.zzfhz
                @Override // com.google.android.gms.internal.ads.zzfgp
                public final /* synthetic */ void zza(Object obj) throws RemoteException {
                    ((com.google.android.gms.ads.internal.client.zzdq) obj).zze(zztVar);
                }
            });
        }
    }

    @Deprecated
    public final void zzn(zzcba zzcbaVar) {
        this.zze.set(zzcbaVar);
    }

    public final void zzo(zzfsb zzfsbVar) {
        this.zzi.set(zzfsbVar);
    }

    public final void zzp(zzcbv zzcbvVar) {
        this.zzf.set(zzcbvVar);
    }

    @Deprecated
    public final void zzq(zzcav zzcavVar) {
        this.zzg.set(zzcavVar);
    }

    @Override // com.google.android.gms.internal.ads.zzfgy
    public final void zzv(zzfgy zzfgyVar) {
        this.zzj = (zzfio) zzfgyVar;
    }

    @Override // com.google.android.gms.internal.ads.zzdbw
    public final void zzdK() {
        zzfio zzfioVar = this.zzj;
        if (zzfioVar != null) {
            zzfioVar.zzdK();
        } else {
            zzfgq.zza(this.zze, zzfii.zza);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdbw
    public final void zze() {
        zzfio zzfioVar = this.zzj;
        if (zzfioVar != null) {
            zzfioVar.zze();
        } else {
            zzfgq.zza(this.zze, zzfij.zza);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdbw
    public final void zzf() {
        zzfio zzfioVar = this.zzj;
        if (zzfioVar != null) {
            zzfioVar.zzf();
        } else {
            zzfgq.zza(this.zze, zzfik.zza);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzddk
    public final void zzg() {
        zzfio zzfioVar = this.zzj;
        if (zzfioVar != null) {
            zzfioVar.zzg();
        } else {
            zzfgq.zza(this.zzc, zzfif.zza);
            zzfgq.zza(this.zze, zzfil.zza);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdbw
    public final void zzdt() {
        zzfio zzfioVar = this.zzj;
        if (zzfioVar != null) {
            zzfioVar.zzdt();
            return;
        }
        AtomicReference atomicReference = this.zzd;
        zzfgq.zza(atomicReference, zzfie.zza);
        zzfgq.zza(this.zze, zzfig.zza);
        zzfgq.zza(atomicReference, zzfib.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzdbw
    public final void zzd(final zzcau zzcauVar, final String str, final String str2) {
        zzfio zzfioVar = this.zzj;
        if (zzfioVar != null) {
            zzfioVar.zzd(zzcauVar, str, str2);
            return;
        }
        zzfgq.zza(this.zzd, new zzfgp() { // from class: com.google.android.gms.internal.ads.zzfht
            @Override // com.google.android.gms.internal.ads.zzfgp
            public final /* synthetic */ void zza(Object obj) throws RemoteException {
                zzcau zzcauVar2 = zzcauVar;
                ((zzcbq) obj).zzg(new zzcce(zzcauVar2.zzb(), zzcauVar2.zzc()));
            }
        });
        zzfgq.zza(this.zzf, new zzfgp() { // from class: com.google.android.gms.internal.ads.zzfhu
            @Override // com.google.android.gms.internal.ads.zzfgp
            public final /* synthetic */ void zza(Object obj) throws RemoteException {
                zzcau zzcauVar2 = zzcauVar;
                ((zzcbv) obj).zze(new zzcce(zzcauVar2.zzb(), zzcauVar2.zzc()), str, str2);
            }
        });
        zzfgq.zza(this.zze, new zzfgp() { // from class: com.google.android.gms.internal.ads.zzfhv
            @Override // com.google.android.gms.internal.ads.zzfgp
            public final /* synthetic */ void zza(Object obj) throws RemoteException {
                ((zzcba) obj).zzi(zzcauVar);
            }
        });
        zzfgq.zza(this.zzg, new zzfgp() { // from class: com.google.android.gms.internal.ads.zzfhw
            @Override // com.google.android.gms.internal.ads.zzfgp
            public final /* synthetic */ void zza(Object obj) throws RemoteException {
                ((zzcav) obj).zze(zzcauVar, str, str2);
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzdbz
    public final void zzdJ(final com.google.android.gms.ads.internal.client.zze zzeVar) {
        zzfio zzfioVar = this.zzj;
        if (zzfioVar != null) {
            zzfioVar.zzdJ(zzeVar);
            return;
        }
        final int i = zzeVar.zza;
        AtomicReference atomicReference = this.zzc;
        zzfgq.zza(atomicReference, new zzfgp() { // from class: com.google.android.gms.internal.ads.zzfia
            @Override // com.google.android.gms.internal.ads.zzfgp
            public final /* synthetic */ void zza(Object obj) throws RemoteException {
                ((zzcbu) obj).zzg(zzeVar);
            }
        });
        zzfgq.zza(atomicReference, new zzfgp() { // from class: com.google.android.gms.internal.ads.zzfhr
            @Override // com.google.android.gms.internal.ads.zzfgp
            public final /* synthetic */ void zza(Object obj) throws RemoteException {
                ((zzcbu) obj).zzf(i);
            }
        });
        zzfgq.zza(this.zze, new zzfgp() { // from class: com.google.android.gms.internal.ads.zzfhs
            @Override // com.google.android.gms.internal.ads.zzfgp
            public final /* synthetic */ void zza(Object obj) throws RemoteException {
                ((zzcba) obj).zzk(i);
            }
        });
    }
}
