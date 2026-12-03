package com.google.android.gms.internal.ads;

import android.view.Surface;
import java.util.ArrayDeque;
import java.util.List;
import java.util.Queue;
import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzacd implements zzaec {
    private final zzadc zza;
    private final zzadd zzb;
    private final zzadk zzc;
    private final Queue zzd;
    private Surface zze;
    private zzv zzf;
    private long zzg;
    private zzadz zzh;
    private Executor zzi;
    private zzacz zzj;

    public zzacd(zzadc zzadcVar, zzadd zzaddVar, zzdo zzdoVar) {
        this.zza = zzadcVar;
        this.zzb = zzaddVar;
        zzadcVar.zzg(zzdoVar);
        this.zzc = new zzadk(new zzacc(this, null), zzadcVar, zzaddVar);
        this.zzd = new ArrayDeque();
        this.zzf = new zzt().zzN();
        this.zzg = -9223372036854775807L;
        this.zzh = zzadz.zzb;
        this.zzi = zzaby.zza;
        this.zzj = zzabw.zza;
    }

    final /* synthetic */ Surface zzA() {
        return this.zze;
    }

    final /* synthetic */ zzadz zzB() {
        return this.zzh;
    }

    final /* synthetic */ Executor zzC() {
        return this.zzi;
    }

    final /* synthetic */ zzacz zzD() {
        return this.zzj;
    }

    @Override // com.google.android.gms.internal.ads.zzaec
    public final void zza() {
        this.zzb.zzd();
        this.zza.zzb();
    }

    @Override // com.google.android.gms.internal.ads.zzaec
    public final void zzb() {
        this.zzb.zzd();
        this.zza.zzc();
    }

    @Override // com.google.android.gms.internal.ads.zzaec
    public final void zzc(zzadz zzadzVar, Executor executor) {
        this.zzh = zzadzVar;
        this.zzi = executor;
    }

    @Override // com.google.android.gms.internal.ads.zzaec
    public final boolean zzd(zzv zzvVar) {
        return true;
    }

    @Override // com.google.android.gms.internal.ads.zzaec
    public final boolean zze() {
        return true;
    }

    @Override // com.google.android.gms.internal.ads.zzaec
    public final void zzf() {
        throw new UnsupportedOperationException();
    }

    @Override // com.google.android.gms.internal.ads.zzaec
    public final void zzg(boolean z) {
        if (z) {
            this.zza.zzl();
        }
        this.zzb.zzd();
        this.zzc.zza();
        this.zzd.clear();
    }

    @Override // com.google.android.gms.internal.ads.zzaec
    public final boolean zzh(boolean z) {
        return this.zza.zzi(z);
    }

    @Override // com.google.android.gms.internal.ads.zzaec
    public final void zzi() {
        this.zzc.zzf();
    }

    @Override // com.google.android.gms.internal.ads.zzaec
    public final boolean zzj() {
        return this.zzc.zzg();
    }

    @Override // com.google.android.gms.internal.ads.zzaec
    public final void zzl(zzacz zzaczVar) {
        this.zzj = zzaczVar;
    }

    @Override // com.google.android.gms.internal.ads.zzaec
    public final void zzm(float f) {
        this.zza.zzn(f);
    }

    @Override // com.google.android.gms.internal.ads.zzaec
    public final void zzn(List list) {
        throw new UnsupportedOperationException();
    }

    @Override // com.google.android.gms.internal.ads.zzaec
    public final void zzo(long j) {
        throw new UnsupportedOperationException();
    }

    @Override // com.google.android.gms.internal.ads.zzaec
    public final void zzp(Surface surface, zzet zzetVar) {
        this.zze = surface;
        this.zza.zzd(surface);
    }

    @Override // com.google.android.gms.internal.ads.zzaec
    public final void zzq() {
        this.zze = null;
        this.zza.zzd(null);
    }

    @Override // com.google.android.gms.internal.ads.zzaec
    public final void zzr(int i) {
        this.zza.zzm(i);
    }

    @Override // com.google.android.gms.internal.ads.zzaec
    public final void zzs(int i, zzv zzvVar, long j, int i2, List list) {
        zzgsj.zzi(list.isEmpty());
        int i3 = zzvVar.zzv;
        zzv zzvVar2 = this.zzf;
        if (i3 != zzvVar2.zzv || zzvVar.zzw != zzvVar2.zzw) {
            this.zzc.zzc(i3, zzvVar.zzw);
        }
        float f = zzvVar.zzz;
        if (f != this.zzf.zzz) {
            this.zza.zze(f);
        }
        this.zzf = zzvVar;
        if (j != this.zzg) {
            this.zzc.zzd(i2, j);
            this.zzg = j;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzaec
    public final void zzt() {
        this.zza.zzh();
    }

    @Override // com.google.android.gms.internal.ads.zzaec
    public final boolean zzu(long j, zzaea zzaeaVar) {
        this.zzd.add(zzaeaVar);
        this.zzc.zze(j);
        this.zzi.execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzabx
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zzy();
            }
        });
        return true;
    }

    @Override // com.google.android.gms.internal.ads.zzaec
    public final void zzw(boolean z) {
        this.zza.zzj(z);
    }

    @Override // com.google.android.gms.internal.ads.zzaec
    public final void zzx() {
    }

    final /* synthetic */ void zzy() {
        this.zzh.zza();
    }

    final /* synthetic */ Queue zzz() {
        return this.zzd;
    }

    @Override // com.google.android.gms.internal.ads.zzaec
    public final Surface zzk() {
        Surface surface = this.zze;
        surface.getClass();
        return surface;
    }

    @Override // com.google.android.gms.internal.ads.zzaec
    public final void zzv(long j, long j2) throws zzaeb {
        try {
            this.zzc.zzb(j, j2);
        } catch (zzjd e) {
            throw new zzaeb(e, this.zzf);
        }
    }
}
