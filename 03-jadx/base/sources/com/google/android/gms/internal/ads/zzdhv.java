package com.google.android.gms.internal.ads;

import com.google.android.gms.ads.admanager.AppEventListener;
import java.util.HashSet;
import java.util.Set;
import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdhv {
    private final Set zza = new HashSet();
    private final Set zzb = new HashSet();
    private final Set zzc = new HashSet();
    private final Set zzd = new HashSet();
    private final Set zze = new HashSet();
    private final Set zzf = new HashSet();
    private final Set zzg = new HashSet();
    private final Set zzh = new HashSet();
    private final Set zzi = new HashSet();
    private final Set zzj = new HashSet();
    private final Set zzk = new HashSet();
    private final Set zzl = new HashSet();
    private final Set zzm = new HashSet();
    private final Set zzn = new HashSet();
    private zzfgy zzo;

    final /* synthetic */ Set zzA() {
        return this.zzm;
    }

    final /* synthetic */ Set zzB() {
        return this.zzn;
    }

    final /* synthetic */ zzfgy zzC() {
        return this.zzo;
    }

    public final zzdhv zza(zzdbw zzdbwVar, Executor executor) {
        this.zze.add(new zzdjv(zzdbwVar, executor));
        return this;
    }

    public final zzdhv zzb(zzddk zzddkVar, Executor executor) {
        this.zzh.add(new zzdjv(zzddkVar, executor));
        return this;
    }

    public final zzdhv zzc(zzdbz zzdbzVar, Executor executor) {
        this.zzi.add(new zzdjv(zzdbzVar, executor));
        return this;
    }

    public final zzdhv zzd(zzdcm zzdcmVar, Executor executor) {
        this.zzl.add(new zzdjv(zzdcmVar, executor));
        return this;
    }

    public final zzdhv zze(AppEventListener appEventListener, Executor executor) {
        this.zzk.add(new zzdjv(appEventListener, executor));
        return this;
    }

    public final zzdhv zzf(com.google.android.gms.ads.internal.client.zza zzaVar, Executor executor) {
        this.zzc.add(new zzdjv(zzaVar, executor));
        return this;
    }

    public final zzdhv zzg(zzdkd zzdkdVar, Executor executor) {
        this.zzd.add(new zzdjv(zzdkdVar, executor));
        return this;
    }

    public final zzdhv zzh(zzdcq zzdcqVar, Executor executor) {
        this.zzf.add(new zzdjv(zzdcqVar, executor));
        return this;
    }

    public final zzdhv zzi(zzddv zzddvVar, Executor executor) {
        this.zzg.add(new zzdjv(zzddvVar, executor));
        return this;
    }

    public final zzdhv zzj(com.google.android.gms.ads.internal.overlay.zzr zzrVar, Executor executor) {
        this.zzn.add(new zzdjv(zzrVar, executor));
        return this;
    }

    public final zzdhv zzk(zzden zzdenVar, Executor executor) {
        this.zzm.add(new zzdjv(zzdenVar, executor));
        return this;
    }

    public final zzdhv zzl(zzfgy zzfgyVar) {
        this.zzo = zzfgyVar;
        return this;
    }

    public final zzdhv zzm(zzdfc zzdfcVar, Executor executor) {
        this.zzb.add(new zzdjv(zzdfcVar, executor));
        return this;
    }

    public final zzdhw zzn() {
        return new zzdhw(this, null);
    }

    final /* synthetic */ Set zzo() {
        return this.zza;
    }

    final /* synthetic */ Set zzp() {
        return this.zzb;
    }

    final /* synthetic */ Set zzq() {
        return this.zzc;
    }

    final /* synthetic */ Set zzr() {
        return this.zzd;
    }

    final /* synthetic */ Set zzs() {
        return this.zze;
    }

    final /* synthetic */ Set zzt() {
        return this.zzf;
    }

    final /* synthetic */ Set zzu() {
        return this.zzg;
    }

    final /* synthetic */ Set zzv() {
        return this.zzh;
    }

    final /* synthetic */ Set zzw() {
        return this.zzi;
    }

    final /* synthetic */ Set zzx() {
        return this.zzj;
    }

    final /* synthetic */ Set zzy() {
        return this.zzk;
    }

    final /* synthetic */ Set zzz() {
        return this.zzl;
    }
}
