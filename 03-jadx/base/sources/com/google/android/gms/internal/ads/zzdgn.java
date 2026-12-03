package com.google.android.gms.internal.ads;

import com.google.android.gms.ads.admanager.AppEventListener;
import com.google.android.gms.ads.rewarded.OnAdMetadataChangedListener;
import javax.annotation.Nullable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdgn implements AppEventListener, OnAdMetadataChangedListener, zzdbw, com.google.android.gms.ads.internal.client.zza, zzden, zzdcq, zzddv, com.google.android.gms.ads.internal.overlay.zzr, zzdcm, zzdkd {
    private final zzdfm zza = new zzdfm(this, null);

    @Nullable
    private zzesh zzb;

    @Nullable
    private zzesl zzc;

    @Nullable
    private zzffj zzd;

    @Nullable
    private zzfio zze;

    private static void zzs(Object obj, zzdgm zzdgmVar) {
        if (obj != null) {
            zzdgmVar.zza(obj);
        }
    }

    @Override // com.google.android.gms.ads.internal.client.zza
    public final void onAdClicked() {
        zzs(this.zzb, zzdfr.zza);
        zzs(this.zzc, zzdge.zza);
    }

    @Override // com.google.android.gms.ads.rewarded.OnAdMetadataChangedListener
    public final void onAdMetadataChanged() {
        zzs(this.zze, zzdgk.zza);
    }

    @Override // com.google.android.gms.ads.admanager.AppEventListener
    public final void onAppEvent(final String str, final String str2) {
        zzs(this.zzb, new zzdgm() { // from class: com.google.android.gms.internal.ads.zzdfe
            @Override // com.google.android.gms.internal.ads.zzdgm
            public final /* synthetic */ void zza(Object obj) {
                ((zzesh) obj).onAppEvent(str, str2);
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzdbw
    public final void zzd(final zzcau zzcauVar, final String str, final String str2) {
        zzs(this.zzb, new zzdgm(zzcauVar, str, str2) { // from class: com.google.android.gms.internal.ads.zzdfl
            @Override // com.google.android.gms.internal.ads.zzdgm
            public final /* synthetic */ void zza(Object obj) {
            }
        });
        zzs(this.zze, new zzdgm() { // from class: com.google.android.gms.internal.ads.zzdfd
            @Override // com.google.android.gms.internal.ads.zzdgm
            public final /* synthetic */ void zza(Object obj) {
                ((zzfio) obj).zzd(zzcauVar, str, str2);
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzdbw
    public final void zzdK() {
        zzs(this.zzb, zzdfo.zza);
        zzs(this.zze, zzdgg.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzdkd
    public final void zzdR() {
        zzs(this.zzb, zzdfs.zza);
    }

    @Override // com.google.android.gms.ads.internal.overlay.zzr
    public final void zzdT() {
        zzs(this.zzd, zzdfy.zza);
    }

    @Override // com.google.android.gms.ads.internal.overlay.zzr
    public final void zzdU(final int i) {
        zzs(this.zzd, new zzdgm() { // from class: com.google.android.gms.internal.ads.zzdfk
            @Override // com.google.android.gms.internal.ads.zzdgm
            public final /* synthetic */ void zza(Object obj) {
                ((zzffj) obj).zzdU(i);
            }
        });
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

    @Override // com.google.android.gms.internal.ads.zzdcq
    public final void zzdr() {
        zzs(this.zzb, zzdfu.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzdbw
    public final void zzds() {
        zzs(this.zzb, zzdfn.zza);
        zzs(this.zze, zzdgf.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzdbw
    public final void zzdt() {
        zzs(this.zzb, zzdfv.zza);
        zzs(this.zze, zzdgl.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzdkd
    public final void zzdu() {
        zzs(this.zzb, zzdft.zza);
        zzs(this.zzc, zzdgd.zza);
        zzs(this.zze, zzdgj.zza);
        zzs(this.zzd, zzdgc.zza);
    }

    @Override // com.google.android.gms.ads.internal.overlay.zzr
    public final void zzdv() {
        zzs(this.zzd, zzdfz.zza);
    }

    @Override // com.google.android.gms.ads.internal.overlay.zzr
    public final void zzdw() {
        zzs(this.zzd, zzdga.zza);
    }

    @Override // com.google.android.gms.ads.internal.overlay.zzr
    public final void zzdx() {
        zzs(this.zzd, zzdgb.zza);
    }

    @Override // com.google.android.gms.ads.internal.overlay.zzr
    public final void zzdy() {
    }

    @Override // com.google.android.gms.ads.internal.overlay.zzr
    public final void zzdz() {
    }

    @Override // com.google.android.gms.internal.ads.zzdbw
    public final void zze() {
        zzs(this.zzb, zzdfp.zza);
        zzs(this.zze, zzdgh.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzdbw
    public final void zzf() {
        zzs(this.zzb, zzdfq.zza);
        zzs(this.zze, zzdgi.zza);
    }

    @Override // com.google.android.gms.ads.internal.overlay.zzr
    public final void zzh() {
        zzs(this.zzd, zzdfx.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzdcm
    public final void zzj(final com.google.android.gms.ads.internal.client.zze zzeVar) {
        zzs(this.zze, new zzdgm() { // from class: com.google.android.gms.internal.ads.zzdfi
            @Override // com.google.android.gms.internal.ads.zzdgm
            public final /* synthetic */ void zza(Object obj) {
                ((zzfio) obj).zzj(zzeVar);
            }
        });
        zzs(this.zzb, new zzdgm() { // from class: com.google.android.gms.internal.ads.zzdfj
            @Override // com.google.android.gms.internal.ads.zzdgm
            public final /* synthetic */ void zza(Object obj) {
                ((zzesh) obj).zzj(zzeVar);
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzddv
    public final void zzl() {
        zzs(this.zzd, zzdfw.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzden
    public final void zzm(final com.google.android.gms.ads.internal.client.zzt zztVar) {
        zzs(this.zzb, new zzdgm() { // from class: com.google.android.gms.internal.ads.zzdff
            @Override // com.google.android.gms.internal.ads.zzdgm
            public final /* synthetic */ void zza(Object obj) {
                ((zzesh) obj).zzm(zztVar);
            }
        });
        zzs(this.zze, new zzdgm() { // from class: com.google.android.gms.internal.ads.zzdfg
            @Override // com.google.android.gms.internal.ads.zzdgm
            public final /* synthetic */ void zza(Object obj) {
                ((zzfio) obj).zzm(zztVar);
            }
        });
        zzs(this.zzd, new zzdgm() { // from class: com.google.android.gms.internal.ads.zzdfh
            @Override // com.google.android.gms.internal.ads.zzdgm
            public final /* synthetic */ void zza(Object obj) {
                ((zzffj) obj).zzm(zztVar);
            }
        });
    }

    public final zzdfm zzn() {
        return this.zza;
    }

    final /* synthetic */ void zzo(zzesh zzeshVar) {
        this.zzb = zzeshVar;
    }

    final /* synthetic */ void zzp(zzesl zzeslVar) {
        this.zzc = zzeslVar;
    }

    final /* synthetic */ void zzq(zzffj zzffjVar) {
        this.zzd = zzffjVar;
    }

    final /* synthetic */ void zzr(zzfio zzfioVar) {
        this.zze = zzfioVar;
    }
}
