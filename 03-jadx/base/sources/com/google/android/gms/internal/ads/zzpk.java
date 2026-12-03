package com.google.android.gms.internal.ads;

import android.os.Looper;
import android.util.SparseArray;
import androidx.media3.exoplayer.analytics.AnalyticsListener;
import java.io.IOException;
import java.util.List;
import org.checkerframework.checker.nullness.qual.RequiresNonNull;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzpk implements zznf {
    private final zzdo zza;
    private final zzbd zzb;
    private final zzbe zzc;
    private final zzpj zzd;
    private final SparseArray zze;
    private zzee zzf;
    private zzbb zzg;
    private zzdy zzh;
    private boolean zzi;

    private final zzng zzae() {
        return zzad(this.zzd.zzb());
    }

    private final zzng zzaf() {
        return zzad(this.zzd.zzc());
    }

    private final zzng zzag(int i, zzwt zzwtVar) {
        zzbb zzbbVar = this.zzg;
        zzbbVar.getClass();
        if (zzwtVar != null) {
            return this.zzd.zze(zzwtVar) != null ? zzad(zzwtVar) : zzaa(zzbf.zza, i, zzwtVar);
        }
        zzbf zzbfVarZzq = zzbbVar.zzq();
        if (i >= zzbfVarZzq.zza()) {
            zzbfVarZzq = zzbf.zza;
        }
        return zzaa(zzbfVarZzq, i, null);
    }

    private final zzng zzah(zzau zzauVar) {
        zzwt zzwtVar;
        return (!(zzauVar instanceof zzjd) || (zzwtVar = ((zzjd) zzauVar).zzh) == null) ? zzZ() : zzad(zzwtVar);
    }

    @Override // com.google.android.gms.internal.ads.zznf
    public final void zzA() {
        if (this.zzi) {
            return;
        }
        final zzng zzngVarZzZ = zzZ();
        this.zzi = true;
        zzY(zzngVarZzZ, -1, new zzdz(zzngVarZzZ) { // from class: com.google.android.gms.internal.ads.zznu
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zznf
    public final void zzB(final int i, final int i2, final boolean z) {
        final zzng zzngVarZzaf = zzaf();
        zzY(zzngVarZzaf, AnalyticsListener.EVENT_RENDERER_READY_CHANGED, new zzdz(zzngVarZzaf, i, i2, z) { // from class: com.google.android.gms.internal.ads.zzof
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zznf
    public final void zzC(final zziu zziuVar) {
        final zzng zzngVarZzaf = zzaf();
        zzY(zzngVarZzaf, 1007, new zzdz(zzngVarZzaf, zziuVar) { // from class: com.google.android.gms.internal.ads.zzoq
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zznf
    public final void zzD(final String str, final long j, final long j2) {
        final zzng zzngVarZzaf = zzaf();
        zzY(zzngVarZzaf, 1008, new zzdz(zzngVarZzaf, str, j2, j) { // from class: com.google.android.gms.internal.ads.zzpa
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zznf
    public final void zzE(final zzv zzvVar, final zziv zzivVar) {
        final zzng zzngVarZzaf = zzaf();
        zzY(zzngVarZzaf, 1009, new zzdz() { // from class: com.google.android.gms.internal.ads.zzpd
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
                ((zzni) obj).zzk(zzngVarZzaf, zzvVar, zzivVar);
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zznf
    public final void zzF(final long j) {
        final zzng zzngVarZzaf = zzaf();
        zzY(zzngVarZzaf, 1010, new zzdz(zzngVarZzaf, j) { // from class: com.google.android.gms.internal.ads.zzpe
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zznf
    public final void zzG(final int i, final long j, final long j2) {
        final zzng zzngVarZzaf = zzaf();
        zzY(zzngVarZzaf, 1011, new zzdz(zzngVarZzaf, i, j, j2) { // from class: com.google.android.gms.internal.ads.zzpf
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zznf
    public final void zzH(final String str) {
        final zzng zzngVarZzaf = zzaf();
        zzY(zzngVarZzaf, 1012, new zzdz(zzngVarZzaf, str) { // from class: com.google.android.gms.internal.ads.zzpg
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zznf
    public final void zzI(final zziu zziuVar) {
        final zzng zzngVarZzae = zzae();
        zzY(zzngVarZzae, 1013, new zzdz(zzngVarZzae, zziuVar) { // from class: com.google.android.gms.internal.ads.zzph
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zznf
    public final void zzJ(final Exception exc) {
        final zzng zzngVarZzaf = zzaf();
        zzY(zzngVarZzaf, 1014, new zzdz(zzngVarZzaf, exc) { // from class: com.google.android.gms.internal.ads.zznk
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zznf
    public final void zzK(final Exception exc) {
        final zzng zzngVarZzaf = zzaf();
        zzY(zzngVarZzaf, AnalyticsListener.EVENT_AUDIO_CODEC_ERROR, new zzdz(zzngVarZzaf, exc) { // from class: com.google.android.gms.internal.ads.zznl
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zznf
    public final void zzL(final zzrl zzrlVar) {
        final zzng zzngVarZzaf = zzaf();
        zzY(zzngVarZzaf, AnalyticsListener.EVENT_AUDIO_TRACK_INITIALIZED, new zzdz(zzngVarZzaf, zzrlVar) { // from class: com.google.android.gms.internal.ads.zznm
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zznf
    public final void zzM(final zzrl zzrlVar) {
        final zzng zzngVarZzaf = zzaf();
        zzY(zzngVarZzaf, AnalyticsListener.EVENT_AUDIO_TRACK_RELEASED, new zzdz(zzngVarZzaf, zzrlVar) { // from class: com.google.android.gms.internal.ads.zznn
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zznf
    public final void zzN(final zziu zziuVar) {
        final zzng zzngVarZzaf = zzaf();
        zzY(zzngVarZzaf, 1015, new zzdz(zzngVarZzaf, zziuVar) { // from class: com.google.android.gms.internal.ads.zznp
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zznf
    public final void zzO(final String str, final long j, final long j2) {
        final zzng zzngVarZzaf = zzaf();
        zzY(zzngVarZzaf, 1016, new zzdz(zzngVarZzaf, str, j2, j) { // from class: com.google.android.gms.internal.ads.zznq
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zznf
    public final void zzP(final zzv zzvVar, final zziv zzivVar) {
        final zzng zzngVarZzaf = zzaf();
        zzY(zzngVarZzaf, 1017, new zzdz() { // from class: com.google.android.gms.internal.ads.zznr
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
                ((zzni) obj).zzl(zzngVarZzaf, zzvVar, zzivVar);
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zznf
    public final void zzQ(final int i, final long j) {
        final zzng zzngVarZzae = zzae();
        zzY(zzngVarZzae, 1018, new zzdz() { // from class: com.google.android.gms.internal.ads.zzns
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
                ((zzni) obj).zzm(zzngVarZzae, i, j);
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zznf
    public final void zzR(final String str) {
        final zzng zzngVarZzaf = zzaf();
        zzY(zzngVarZzaf, 1019, new zzdz(zzngVarZzaf, str) { // from class: com.google.android.gms.internal.ads.zznt
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zznf
    public final void zzS(final zziu zziuVar) {
        final zzng zzngVarZzae = zzae();
        zzY(zzngVarZzae, 1020, new zzdz() { // from class: com.google.android.gms.internal.ads.zznv
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
                ((zzni) obj).zzdh(zzngVarZzae, zziuVar);
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zznf
    public final void zzT(final Object obj, final long j) {
        final zzng zzngVarZzaf = zzaf();
        zzY(zzngVarZzaf, 26, new zzdz() { // from class: com.google.android.gms.internal.ads.zznw
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj2) {
                ((zzni) obj2).zzo(zzngVarZzaf, obj, j);
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zznf
    public final void zzU(final long j, final int i) {
        final zzng zzngVarZzae = zzae();
        zzY(zzngVarZzae, 1021, new zzdz(zzngVarZzae, j, i) { // from class: com.google.android.gms.internal.ads.zznx
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zznf
    public final void zzV(final Exception exc) {
        final zzng zzngVarZzaf = zzaf();
        zzY(zzngVarZzaf, AnalyticsListener.EVENT_VIDEO_CODEC_ERROR, new zzdz(zzngVarZzaf, exc) { // from class: com.google.android.gms.internal.ads.zzny
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zznf
    public final void zzW(final int i) {
        final zzng zzngVarZzZ = zzZ();
        zzY(zzngVarZzZ, AnalyticsListener.EVENT_DROPPED_SEEKS_WHILE_SCRUBBING, new zzdz(zzngVarZzZ, i) { // from class: com.google.android.gms.internal.ads.zznz
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzaba
    public final void zzX(final int i, final long j, final long j2) {
        final zzng zzngVarZzad = zzad(this.zzd.zzd());
        zzY(zzngVarZzad, 1006, new zzdz() { // from class: com.google.android.gms.internal.ads.zzpb
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
                ((zzni) obj).zzdg(zzngVarZzad, i, j, j2);
            }
        });
    }

    protected final void zzY(zzng zzngVar, int i, zzdz zzdzVar) {
        this.zze.put(i, zzngVar);
        zzee zzeeVar = this.zzf;
        zzeeVar.zzd(i, zzdzVar);
        zzeeVar.zze();
    }

    protected final zzng zzZ() {
        return zzad(this.zzd.zza());
    }

    @Override // com.google.android.gms.internal.ads.zzaz
    public final void zza(zzbb zzbbVar, zzay zzayVar) {
    }

    @RequiresNonNull({"player"})
    protected final zzng zzaa(zzbf zzbfVar, int i, zzwt zzwtVar) {
        zzwt zzwtVar2 = true == zzbfVar.zzg() ? null : zzwtVar;
        long jZzb = this.zza.zzb();
        boolean z = zzbfVar.equals(this.zzg.zzq()) && i == this.zzg.zzs();
        long jZzp = 0;
        if (zzwtVar2 == null || !zzwtVar2.zzb()) {
            if (z) {
                jZzp = this.zzg.zzA();
            } else if (!zzbfVar.zzg()) {
                long j = zzbfVar.zzb(i, this.zzc, 0L).zzl;
                jZzp = zzfk.zzp(0L);
            }
        } else if (z && this.zzg.zzy() == zzwtVar2.zzb && this.zzg.zzz() == zzwtVar2.zzc) {
            jZzp = this.zzg.zzu();
        }
        return new zzng(jZzb, zzbfVar, i, zzwtVar2, jZzp, this.zzg.zzq(), this.zzg.zzs(), this.zzd.zza(), this.zzg.zzu(), this.zzg.zzw());
    }

    final /* synthetic */ void zzab(zzbb zzbbVar, zzni zzniVar, zzs zzsVar) {
        zzniVar.zzdi(zzbbVar, new zznh(zzsVar, this.zze));
    }

    final /* synthetic */ void zzac() {
        final zzng zzngVarZzZ = zzZ();
        zzY(zzngVarZzZ, AnalyticsListener.EVENT_PLAYER_RELEASED, new zzdz(zzngVarZzZ) { // from class: com.google.android.gms.internal.ads.zzpc
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
            }
        });
        this.zzf.zzf();
    }

    @Override // com.google.android.gms.internal.ads.zzxe
    public final void zzai(int i, zzwt zzwtVar, final zzwk zzwkVar, final zzwp zzwpVar, final int i2) {
        final zzng zzngVarZzag = zzag(i, zzwtVar);
        zzY(zzngVarZzag, 1000, new zzdz(zzngVarZzag, zzwkVar, zzwpVar, i2) { // from class: com.google.android.gms.internal.ads.zzob
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzxe
    public final void zzaj(int i, zzwt zzwtVar, final zzwk zzwkVar, final zzwp zzwpVar) {
        final zzng zzngVarZzag = zzag(i, zzwtVar);
        zzY(zzngVarZzag, 1001, new zzdz(zzngVarZzag, zzwkVar, zzwpVar) { // from class: com.google.android.gms.internal.ads.zzoc
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzxe
    public final void zzak(int i, zzwt zzwtVar, final zzwk zzwkVar, final zzwp zzwpVar) {
        final zzng zzngVarZzag = zzag(i, zzwtVar);
        zzY(zzngVarZzag, 1002, new zzdz(zzngVarZzag, zzwkVar, zzwpVar) { // from class: com.google.android.gms.internal.ads.zzod
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzxe
    public final void zzal(int i, zzwt zzwtVar, final zzwk zzwkVar, final zzwp zzwpVar, final IOException iOException, final boolean z) {
        final zzng zzngVarZzag = zzag(i, zzwtVar);
        zzY(zzngVarZzag, 1003, new zzdz() { // from class: com.google.android.gms.internal.ads.zzoe
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
                ((zzni) obj).zzh(zzngVarZzag, zzwkVar, zzwpVar, iOException, z);
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzxe
    public final void zzam(int i, zzwt zzwtVar, final zzwp zzwpVar) {
        final zzng zzngVarZzag = zzag(i, zzwtVar);
        zzY(zzngVarZzag, 1004, new zzdz() { // from class: com.google.android.gms.internal.ads.zzog
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
                ((zzni) obj).zzdf(zzngVarZzag, zzwpVar);
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzaz
    public final void zzc(final zzak zzakVar, final int i) {
        final zzng zzngVarZzZ = zzZ();
        zzY(zzngVarZzZ, 1, new zzdz(zzngVarZzZ, zzakVar, i) { // from class: com.google.android.gms.internal.ads.zzoi
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzaz
    public final void zzd(final zzbn zzbnVar) {
        final zzng zzngVarZzZ = zzZ();
        zzY(zzngVarZzZ, 2, new zzdz(zzngVarZzZ, zzbnVar) { // from class: com.google.android.gms.internal.ads.zzoj
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzaz
    public final void zze(final zzan zzanVar) {
        final zzng zzngVarZzZ = zzZ();
        zzY(zzngVarZzZ, 14, new zzdz(zzngVarZzZ, zzanVar) { // from class: com.google.android.gms.internal.ads.zzow
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzaz
    public final void zzf(final boolean z) {
        final zzng zzngVarZzZ = zzZ();
        zzY(zzngVarZzZ, 3, new zzdz(zzngVarZzZ, z) { // from class: com.google.android.gms.internal.ads.zzok
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzaz
    public final void zzg(final zzax zzaxVar) {
        final zzng zzngVarZzZ = zzZ();
        zzY(zzngVarZzZ, 13, new zzdz(zzngVarZzZ, zzaxVar) { // from class: com.google.android.gms.internal.ads.zzol
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzaz
    public final void zzh(final boolean z, final int i) {
        final zzng zzngVarZzZ = zzZ();
        zzY(zzngVarZzZ, -1, new zzdz(zzngVarZzZ, z, i) { // from class: com.google.android.gms.internal.ads.zzom
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzaz
    public final void zzi(final int i) {
        final zzng zzngVarZzZ = zzZ();
        zzY(zzngVarZzZ, 4, new zzdz() { // from class: com.google.android.gms.internal.ads.zzon
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
                ((zzni) obj).zze(zzngVarZzZ, i);
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzaz
    public final void zzj(final boolean z, final int i) {
        final zzng zzngVarZzZ = zzZ();
        zzY(zzngVarZzZ, 5, new zzdz(zzngVarZzZ, z, i) { // from class: com.google.android.gms.internal.ads.zzoo
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzaz
    public final void zzk(final int i) {
        final zzng zzngVarZzZ = zzZ();
        zzY(zzngVarZzZ, 6, new zzdz(zzngVarZzZ, i) { // from class: com.google.android.gms.internal.ads.zzop
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzaz
    public final void zzl(final boolean z) {
        final zzng zzngVarZzZ = zzZ();
        zzY(zzngVarZzZ, 7, new zzdz(zzngVarZzZ, z) { // from class: com.google.android.gms.internal.ads.zzor
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzaz
    public final void zzm(final zzau zzauVar) {
        final zzng zzngVarZzah = zzah(zzauVar);
        zzY(zzngVarZzah, 10, new zzdz() { // from class: com.google.android.gms.internal.ads.zzos
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
                ((zzni) obj).zzg(zzngVarZzah, zzauVar);
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzaz
    public final void zzn(final zzau zzauVar) {
        final zzng zzngVarZzah = zzah(zzauVar);
        zzY(zzngVarZzah, 10, new zzdz(zzngVarZzah, zzauVar) { // from class: com.google.android.gms.internal.ads.zzot
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzaz
    public final void zzp(final zzav zzavVar) {
        final zzng zzngVarZzZ = zzZ();
        zzY(zzngVarZzZ, 12, new zzdz(zzngVarZzZ, zzavVar) { // from class: com.google.android.gms.internal.ads.zzov
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzaz
    public final void zzq(final int i) {
        final zzng zzngVarZzaf = zzaf();
        zzY(zzngVarZzaf, 21, new zzdz(zzngVarZzaf, i) { // from class: com.google.android.gms.internal.ads.zzoy
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzaz
    public final void zzr(final float f) {
        final zzng zzngVarZzaf = zzaf();
        zzY(zzngVarZzaf, 22, new zzdz(zzngVarZzaf, f) { // from class: com.google.android.gms.internal.ads.zzno
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzaz
    public final void zzs(final boolean z) {
        final zzng zzngVarZzaf = zzaf();
        zzY(zzngVarZzaf, 23, new zzdz(zzngVarZzaf, z) { // from class: com.google.android.gms.internal.ads.zzox
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzaz
    public final void zzt(final zzbv zzbvVar) {
        final zzng zzngVarZzaf = zzaf();
        zzY(zzngVarZzaf, 25, new zzdz() { // from class: com.google.android.gms.internal.ads.zzoz
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
                zzng zzngVar = zzngVarZzaf;
                zzbv zzbvVar2 = zzbvVar;
                ((zzni) obj).zzp(zzngVar, zzbvVar2);
                int i = zzbvVar2.zzb;
                int i2 = zzbvVar2.zzc;
                float f = zzbvVar2.zzd;
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzaz
    public final void zzu(final int i, final int i2) {
        final zzng zzngVarZzaf = zzaf();
        zzY(zzngVarZzaf, 24, new zzdz(zzngVarZzaf, i, i2) { // from class: com.google.android.gms.internal.ads.zzoa
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zznf
    public final void zzv(zzni zzniVar) {
        this.zzf.zzb(zzniVar);
    }

    @Override // com.google.android.gms.internal.ads.zznf
    public final void zzw(zzni zzniVar) {
        this.zzf.zzc(zzniVar);
    }

    @Override // com.google.android.gms.internal.ads.zznf
    public final void zzx(final zzbb zzbbVar, Looper looper) {
        boolean z = true;
        if (this.zzg != null && !this.zzd.zzi().isEmpty()) {
            z = false;
        }
        zzgsj.zzi(z);
        zzbbVar.getClass();
        this.zzg = zzbbVar;
        zzdo zzdoVar = this.zza;
        this.zzh = zzdoVar.zzd(looper, null);
        this.zzf = this.zzf.zza(looper, zzdoVar, new zzea() { // from class: com.google.android.gms.internal.ads.zzpi
            @Override // com.google.android.gms.internal.ads.zzea
            public final /* synthetic */ void zza(Object obj, zzs zzsVar) {
                this.zza.zzab(zzbbVar, (zzni) obj, zzsVar);
            }
        });
    }

    private final zzng zzad(zzwt zzwtVar) {
        this.zzg.getClass();
        zzbf zzbfVarZze = zzwtVar == null ? null : this.zzd.zze(zzwtVar);
        if (zzwtVar != null && zzbfVarZze != null) {
            return zzaa(zzbfVarZze, zzbfVarZze.zzo(zzwtVar.zza, this.zzb).zzc, zzwtVar);
        }
        int iZzs = this.zzg.zzs();
        zzbf zzbfVarZzq = this.zzg.zzq();
        if (iZzs >= zzbfVarZzq.zza()) {
            zzbfVarZzq = zzbf.zza;
        }
        return zzaa(zzbfVarZzq, iZzs, null);
    }

    @Override // com.google.android.gms.internal.ads.zznf
    public final void zzy() {
        zzdy zzdyVar = this.zzh;
        zzdyVar.getClass();
        zzdyVar.zzm(new Runnable() { // from class: com.google.android.gms.internal.ads.zznj
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zzac();
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zznf
    public final void zzz(List list, zzwt zzwtVar) {
        zzbb zzbbVar = this.zzg;
        zzbbVar.getClass();
        this.zzd.zzh(list, zzwtVar, zzbbVar);
    }

    @Override // com.google.android.gms.internal.ads.zzaz
    public final void zzb(zzbf zzbfVar, final int i) {
        zzbb zzbbVar = this.zzg;
        zzbbVar.getClass();
        this.zzd.zzg(zzbbVar);
        final zzng zzngVarZzZ = zzZ();
        zzY(zzngVarZzZ, 0, new zzdz(zzngVarZzZ, i) { // from class: com.google.android.gms.internal.ads.zzoh
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzaz
    public final void zzo(final zzba zzbaVar, final zzba zzbaVar2, final int i) {
        if (i == 1) {
            this.zzi = false;
            i = 1;
        }
        zzpj zzpjVar = this.zzd;
        zzbb zzbbVar = this.zzg;
        zzbbVar.getClass();
        zzpjVar.zzf(zzbbVar);
        final zzng zzngVarZzZ = zzZ();
        zzY(zzngVarZzZ, 11, new zzdz() { // from class: com.google.android.gms.internal.ads.zzou
            @Override // com.google.android.gms.internal.ads.zzdz
            public final /* synthetic */ void zza(Object obj) {
                ((zzni) obj).zzde(zzngVarZzZ, zzbaVar, zzbaVar2, i);
            }
        });
    }

    public zzpk(zzdo zzdoVar) {
        zzdoVar.getClass();
        this.zza = zzdoVar;
        this.zzf = new zzee(zzfk.zze().getThread());
        zzbd zzbdVar = new zzbd();
        this.zzb = zzbdVar;
        this.zzc = new zzbe();
        this.zzd = new zzpj(zzbdVar);
        this.zze = new SparseArray();
    }
}
