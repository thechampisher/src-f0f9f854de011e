package com.google.android.gms.internal.ads;

import com.google.android.gms.common.util.Clock;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcyo implements zzddk, com.google.android.gms.ads.internal.client.zza, zzdfc, zzdcq, zzdbw, zzdhn {
    private final Clock zza;
    private final zzcec zzb;

    public zzcyo(Clock clock, zzcec zzcecVar) {
        this.zza = clock;
        this.zzb = zzcecVar;
    }

    @Override // com.google.android.gms.ads.internal.client.zza
    public final void onAdClicked() {
        this.zzb.zzf();
    }

    @Override // com.google.android.gms.internal.ads.zzdbw
    public final void zzd(zzcau zzcauVar, String str, String str2) {
    }

    @Override // com.google.android.gms.internal.ads.zzdbw
    public final void zzdK() {
    }

    @Override // com.google.android.gms.internal.ads.zzdfc
    public final void zzdP(zzcai zzcaiVar) {
    }

    @Override // com.google.android.gms.internal.ads.zzdfc
    public final void zzdQ(zzfjv zzfjvVar) {
        this.zzb.zzd(this.zza.elapsedRealtime());
    }

    @Override // com.google.android.gms.internal.ads.zzdcq
    public final void zzdr() {
        this.zzb.zze();
    }

    @Override // com.google.android.gms.internal.ads.zzdbw
    public final void zzds() {
        this.zzb.zzg();
    }

    @Override // com.google.android.gms.internal.ads.zzdbw
    public final void zzdt() {
    }

    @Override // com.google.android.gms.internal.ads.zzdbw
    public final void zze() {
    }

    @Override // com.google.android.gms.internal.ads.zzdbw
    public final void zzf() {
    }

    @Override // com.google.android.gms.internal.ads.zzddk
    public final void zzg() {
        this.zzb.zzh(true);
    }

    public final void zzi(com.google.android.gms.ads.internal.client.zzm zzmVar) {
        this.zzb.zza(zzmVar);
    }

    @Override // com.google.android.gms.internal.ads.zzdhn
    public final void zzj(zzbha.zzb zzbVar) {
        this.zzb.zzb();
    }

    @Override // com.google.android.gms.internal.ads.zzdhn
    public final void zzk(zzbha.zzb zzbVar) {
    }

    @Override // com.google.android.gms.internal.ads.zzdhn
    public final void zzl(zzbha.zzb zzbVar) {
        this.zzb.zzc();
    }

    @Override // com.google.android.gms.internal.ads.zzdhn
    public final void zzm(boolean z) {
    }

    @Override // com.google.android.gms.internal.ads.zzdhn
    public final void zzn(boolean z) {
    }

    @Override // com.google.android.gms.internal.ads.zzdhn
    public final void zzo() {
    }

    public final String zzp() {
        return this.zzb.zzj();
    }
}
